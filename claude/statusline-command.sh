#!/usr/bin/env bash
# Claude Code statusLine
# Shows (single line): model, context tokens, time idle since the last
# turn ended, 5h usage + reset, 7d usage + reset

input=$(cat)

model=$(echo "$input" | jq -r '.model.display_name')

used_pct=$(echo "$input" | jq -r '.context_window.used_percentage // empty')
# tokens in the current context: input + cache tokens of the latest request,
# falling back to percentage x window size when current_usage is absent
used_tokens=$(echo "$input" | jq -r '
  .context_window as $c
  | if $c.current_usage then
      ($c.current_usage.input_tokens // 0)
      + ($c.current_usage.cache_creation_input_tokens // 0)
      + ($c.current_usage.cache_read_input_tokens // 0)
    elif ($c.used_percentage != null and $c.context_window_size != null) then
      ($c.used_percentage * $c.context_window_size / 100 | floor)
    else empty end')

five_pct=$(echo "$input" | jq -r '.rate_limits.five_hour.used_percentage // empty')
five_reset=$(echo "$input" | jq -r '.rate_limits.five_hour.resets_at // empty')
week_pct=$(echo "$input" | jq -r '.rate_limits.seven_day.used_percentage // empty')
week_reset=$(echo "$input" | jq -r '.rate_limits.seven_day.resets_at // empty')

# --- Reset-time parsing ---
# `resets_at` may be a unix epoch (number) OR an ISO 8601 string, and the
# environment may have either BSD date (macOS default) or GNU date (e.g. from
# `coreutils`) first on PATH, which use incompatible flags for the same job.
# Try every combination; if none work, return nothing so the caller can drop
# the "(resets ...)" text entirely instead of printing an empty parenthetical.
format_reset() {
  local value="$1" fmt="$2" out=""

  [ -z "$value" ] && return

  if [[ "$value" =~ ^[0-9]+$ ]]; then
    # Epoch seconds
    out=$(date -d "@$value" "$fmt" 2>/dev/null)
    [ -z "$out" ] && out=$(date -r "$value" "$fmt" 2>/dev/null)
  else
    # ISO 8601 string (strip fractional seconds, e.g. .123Z, which BSD date rejects)
    local clean
    clean=$(echo "$value" | sed -E 's/\.[0-9]+(Z|[+-][0-9]{2}:?[0-9]{2})?$/\1/')
    out=$(date -d "$clean" "$fmt" 2>/dev/null)
    [ -z "$out" ] && out=$(date -j -f "%Y-%m-%dT%H:%M:%SZ" "$clean" "$fmt" 2>/dev/null)
    [ -z "$out" ] && out=$(date -j -f "%Y-%m-%dT%H:%M:%S%z" "$clean" "$fmt" 2>/dev/null)
  fi

  echo "$out"
}

five_time=$(format_reset "$five_reset" "+%H:%M")
week_time=$(format_reset "$week_reset" "+%a %H:%M")

# --- Idle time ---
# the input has no idle field, so read the end of the transcript. prints the
# time since the last turn ended or was interrupted, or nothing while a turn is
# running. built-in slash commands and subagent messages don't count.
format_idle() {
  local transcript="$1" seconds

  [ -f "$transcript" ] || return

  seconds=$(tail -c 1000000 "$transcript" | grep -E '"type":"(user|assistant)"' | jq -Rrn '
    def text: .message.content | if type == "array" then (map(.text? // "") | join("")) else (. // "") end;
    [inputs | fromjson? | select(.type == "user" or .type == "assistant")
      | select((.isMeta or .isSidechain) | not)
      | select(text | test("^<(command-name|local-command)") | not)]
    | last // empty
    | select(if .type == "assistant" then .message.stop_reason != "tool_use" and .message.stop_reason != null
             else (text | startswith("[Request interrupted")) end)
    | now - (.timestamp | sub("\\.[0-9]+Z$"; "Z") | fromdate) | floor' 2>/dev/null)

  [ -z "$seconds" ] && return

  if [ "$seconds" -lt 60 ]; then
    echo "<1m"
  elif [ "$seconds" -lt 3600 ]; then
    echo "$((seconds / 60))m"
  else
    echo "$((seconds / 3600))h $((seconds % 3600 / 60))m"
  fi
}

idle_time=$(format_idle "$(echo "$input" | jq -r '.transcript_path // empty')")
cache_expires=$(echo "$input" | jq -r '.prompt_cache.expires_at // empty | floor')
cache_ttl=$(echo "$input" | jq -r '.prompt_cache.ttl // empty')

RESET=$'\033[0m'
GREEN=$'\033[32m'
MAGENTA=$'\033[35m'
CYAN=$'\033[36m'
BLUE=$'\033[34m'
YELLOW=$'\033[33m'
RED=$'\033[31m'
DIM=$'\033[2m'

SEP=" ${DIM}│${RESET} "

# colour by usage: base colour under 50%, yellow under 80%, red from 80%
level() {
  local used="$1" base="$2"
  awk -v u="$used" -v b="$base" -v y="$YELLOW" -v r="$RED" \
    'BEGIN { if (u >= 80) printf "%s", r; else if (u >= 50) printf "%s", y; else printf "%s", b }'
}

parts=()

if [ -n "$model" ]; then
  parts+=("${MAGENTA}${model}${RESET}")
fi

if [ -n "$used_tokens" ]; then
  # red from 250k tokens or 80% of the window, yellow from 150k, cyan otherwise
  c=$(awk -v p="${used_pct:-0}" -v t="$used_tokens" -v b="$CYAN" -v y="$YELLOW" -v r="$RED" \
    'BEGIN { if (t >= 250000 || p >= 80) printf "%s", r; else if (t >= 150000) printf "%s", y; else printf "%s", b }')
  tokens_fmt=$(awk -v t="$used_tokens" 'BEGIN { if (t >= 1000) printf "%.1fk", t / 1000; else printf "%d", t }')
  parts+=("${DIM}context${RESET} ${c}${tokens_fmt}${RESET}")
fi

if [ -n "$idle_time" ]; then
  # yellow when the prompt cache is about to expire (last 10 minutes of a 1h
  # cache, last minute of a 5m one), red once it has expired
  c=""
  if [ -n "$cache_expires" ]; then
    cache_left=$((cache_expires - $(date +%s)))
    cache_warn=600
    [ "$cache_ttl" = "5m" ] && cache_warn=60
    if [ "$cache_left" -le 0 ]; then
      c="$RED"
    elif [ "$cache_left" -le "$cache_warn" ]; then
      c="$YELLOW"
    fi
  fi
  parts+=("${DIM}idle${RESET} ${c}${idle_time}${RESET}")
fi

if [ -n "$five_pct" ]; then
  c=$(level "$five_pct" "$GREEN")
  seg="${DIM}5h${RESET} ${c}$(printf "%.0f" "$five_pct")%${RESET}"
  [ -n "$five_time" ] && seg+=" ${DIM}resets ${five_time}${RESET}"
  parts+=("$seg")
fi

if [ -n "$week_pct" ]; then
  c=$(level "$week_pct" "$BLUE")
  seg="${DIM}7d${RESET} ${c}$(printf "%.0f" "$week_pct")%${RESET}"
  [ -n "$week_time" ] && seg+=" ${DIM}resets ${week_time}${RESET}"
  parts+=("$seg")
fi

line=""
for p in "${parts[@]}"; do
  if [ -z "$line" ]; then
    line="$p"
  else
    line="${line}${SEP}${p}"
  fi
done

printf "%s" "$line"
