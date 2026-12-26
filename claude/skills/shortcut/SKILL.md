---
name: shortcut
description: Read, draft, create and update Shortcut stories and epics with the `short` CLI. Use when the user mentions a story, ticket, epic or column, gives a story number (for example "story 344" or "sc-305"), or asks to write up work for the backlog. Story numbers are Shortcut stories, not GitHub issues.
---

# Shortcut stories

Shortcut is the user's tracker. Use the `short` CLI (on the PATH) for every
read and write. Do not use the browser. A story or ticket number is a Shortcut
story: read it with `short story <id>` before searching anywhere else.

The workspace is `readstack`. New stories go to the `web` team unless the user
says otherwise.

## Talking about stories

- Name stories by title only, in lists, questions and dependency notes. Ids go
  in commands, not in chat.
- Say "story", not "ticket" or "issue".

## Writing a story

1. If the user shares an existing story to revise, review it first: say
   whether it is worth doing and what is wrong with the write-up. Then give the
   revised version.
2. Read the story's epic, if it has one, and the related code.
3. Load the `write` skill and follow its wording rules and story word limit.
   The format below decides the structure.
4. Draft the story in the format below and show it as a raw Markdown code
   block, so the user can paste it.
5. Create or update the story only after the user approves, unless they said
   to skip review.
6. Read the story back with `short story <id>` to check it.

### Format

```markdown
## Short title

### Problem

One paragraph: current behaviour and why it is a problem.

- One bullet per failure mode or edge case worth calling out

### Proposed change

One sentence on where this fits: which function or composable it touches, and
what runs before and after it.

1. Step one: what it computes or decides
2. Step two

### Acceptance criteria

- What a reviewer would check

### Not in scope

- Related work this story leaves out
```

- Drop "Not in scope" when there is nothing a reader would wrongly assume is
  included.
- Steps say what to decide or check, not how to write it. No variable names,
  ref names or Tailwind classes. Existing functions, composables and library
  names are fine as pointers.
- Fold a non-obvious constraint into its step as one plain sentence. No
  separate implementation notes, no files-affected list, no test structure.
- Use a table of input, expected output and notes when the logic has several
  separate cases.
- A short example of an unfamiliar API is fine in a "Reference" section after
  the steps. Keep it to a few lines, not a drop-in implementation.
- Keep regex lists or type definitions only when the exact shape is the point.
- Short, direct sentences. No jargon such as "graceful fallback" or "escape
  hatch".
- Shortcut turns a bare `#123` into a link to the story with that number. Write
  a pull request as a full Markdown link: `[<repo>#<number>](<url>)`.

## Writing an epic

Give the problem, the goal and the decisions already made. Do not list the
epic's stories or their status, because Shortcut already shows them. Draft,
approve and read back an epic the same way as a story.

## Columns

Columns are priority tiers. Put a new story in the column the user names. If
they name none, ask. Default to Up Next only for clearly urgent work. Epic
child stories go in the column that matches their own priority. Epics use the
"to do" epic state. The user curates the order of Up Next: place a story where
they ask and do not reorder others.

| Column      | State id    | Meaning                          |
| ----------- | ----------- | -------------------------------- |
| Up Next     | `500000007` | do now                           |
| Post launch | `500000038` | after launch                     |
| Backlog     | `500000006` | whenever, if at all              |
| Parser bugs | `500000037` | ongoing parser stream (epic #59) |
| In Progress | `500000008` | being worked on                  |
| Done        | `500000010` | finished                         |
| Car Park    | `500000018` | retired, archived stories only   |

Run `short workflows` if an id stops working.

## Commands

Write descriptions and comments to a temporary file outside the repo and pass
them as `"$(cat <file>)"`. Typed straight inside double quotes, the shell runs
anything in backticks and expands `$`.

- Create: `short create --title "..." --state <id> --type bug|feature|chore --description "$(cat <file>)"`.
  `short create -I` prints nothing on success, so check with a
  search.
- Read: `short story <id>`. Open in the browser with `--open`.
- Update a description: `short story <id> -d "$(cat <file>)"`. Add a comment:
  `short story <id> -c "$(cat <file>)"`.
- Epics: `short epic view <id>`, `short epic comments <id>` and
  `short epic update <id> -d "$(cat <file>)"`.
- Search by column: `short search -s <state-id>`. zsh does not split `$vars`
  into words, so list ids inline in loops.
- Tasks: `short story <id> --task "text"` adds one. `--task-complete "text"`
  toggles every task whose text matches it as a case-insensitive regex, so
  escape regex characters and anchor with `^...$`, or it silently matches
  nothing.
- Raw API: `short api <path>`. It only sends flat string fields.

## Custom fields

`short story` has no custom-field flag, and `short api` cannot send the nested
`custom_fields` array. To set them, write a scratch `.mjs` script that imports
the CLI's own authenticated client (default export of
`~/.local/share/mise/installs/npm-shortcut-cli-shortcut-cli/latest/lib/node_modules/@shortcut-cli/shortcut-cli/build/lib/client.js`)
and calls `client.request({path, method: 'PUT', headers, body})` on
`/api/v3/stories/{id}` with `{story_type, custom_fields: [{field_id, value_id}]}`.
The PUT replaces the whole set, so send every field the story should keep. Do
not read the token config: the client handles auth. The same client deletes a
task: DELETE `/api/v3/stories/{id}/tasks/{taskId}`.

| Field           | Field id                               | Values                                                                                                                            |
| --------------- | -------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------- |
| Technical Area  | `69efa43d-82e3-4b36-b916-90e8fbc109e7` | Laravel `69efa43d-c44d-4174-93da-c11aa50b7445`, Parser `69efa43d-5e1e-48ee-bac8-53caec278edd`, Vue `69efa43d-890b-4989-ba13-5db929f7a623` |
| Skill Set       | `69efa43d-d5fa-40af-ad0b-0b27a6448b11` | Frontend `69efa43d-0d0b-4977-b59a-cd456ff3f8bc`, Backend `69efa43d-f5f0-4229-8e41-495ad28e6ba0`                                    |
| Product Area    | `69efa43d-3688-486b-bcf9-efdf56d2056e` | Library `69efa43d-1de2-4bc9-80e0-411eb47399f6`                                                                                    |

Run `short custom-fields` to list them again.
