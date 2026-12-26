---
name: write
description: "Write or rewrite text other people read: READMEs, docs, how-to guides, PR descriptions, commit message bodies, Shortcut stories, release notes and review replies. Plain, direct and friendly, like a teammate explaining it at your desk. Use whenever the user asks to write, draft, rewrite, tidy or simplify text for someone else, even without naming this skill."
---

# write: short, plain text for teammates

The reader is smart, new to the topic and skimming. They should get the point on the first read, in the fewest words that still make it clear. Write like a teammate explaining it at your desk: "you", contractions, everyday verbs, no slang or hype.

## Limits

Count prose words, leaving out template text, code blocks and footers.

| Text | Limit |
|---|---|
| PR description | 150; 250 if it holds two separate fixes |
| Story | 120 across Problem and Proposed change; other sections don't count |
| Review reply | 40 |
| Commit body | two sentences |
| Docs, READMEs | no fixed limit: only what the reader will act on |

## What to say

- Start with what the reader can now do, or what was broken. Never with how it was built.
- For a bug fix, show it before explaining it, then give the cause and the fix in a sentence or two each:
  - **Before:** saving a form with an empty date showed a blank page.
  - **After:** it saves, and the date stays empty.
- When something works for a reason the reader wouldn't guess, give that reason in one sentence.
- Keep a caveat only if it changes what the reader does. Say plainly what doesn't work or wasn't tested.
- Always name another feature, tool or team the change also affects.
- In a story, keep decisions already made and traps: ways the obvious fix goes wrong.
- Leave out what the diff, code or linked story already shows. Say each fact once.
- Offer an open decision as options, not a verdict.

## How to word it

- One idea per sentence, usually under 20 words. If it needs a second read, split it.
- Say who does what, with a plain verb: "the app saves the draft", not "draft persistence is handled".
- Describe what people see before what the code does. Use the name the reader knows, not the internal one.
- Name a class, flag or field only if the reader will look it up or type it. Explain any other technical term in a few words, or drop it.
- Pick the everyday word: "use", "start", "so", "before", not "utilize", "initiate", "consequently", "prior to".
- Cut words that add nothing: "in order to", "it's worth noting", "currently", "various", "effectively".
- Don't trade words for density. Dropped articles, stacked nouns and clipped fragments are harder to read, not simpler.

| Instead of | Write |
|---|---|
| Implements retry handling for transient upload failures | If an upload fails, the app tries again |
| The expiry validation logic was not being applied to cached sessions | Expired sessions still worked if they were cached |
| Note that this requires the flag to be enabled prior to deployment | Turn the flag on before you deploy |

## Docs and steps

- Say what's needed first, then number the steps: the action, the exact command in a fenced block, and what success looks like.
- Give common failures as the reader sees them, with the fix.
- Put the main path first and edge cases last. Describe how it works today, with no history.
- Name headings after the reader's task: "Set it up once", not "Overview".

## Before showing it

1. Check names, commands, numbers and ids against the source. Keep them exact, in backticks.
2. Count the words, with `wc -w` if there's a shell. Over the limit, drop the least useful point whole, but never an effect on something else, a decision or a trap. Don't squeeze every sentence.
3. Reread it as the newcomer. Check each sentence against "How to word it" and rewrite the ones that fail.

Show only the version that passes.
