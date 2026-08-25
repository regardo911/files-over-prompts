<!-- The paths that decide whether a file in this repo does anything after you copy it. Every one of these is in the book; they are gathered here because installing is when you need them all at once. -->

# Where each thing has to live

The install paths, in one place, because getting one wrong fails silently. A slash
command in the wrong directory is not an error. It just never appears.

## The four CLAUDE.md scopes

| Scope | Path | What it is for |
|---|---|---|
| Managed | deployed by your organization | Company-wide defaults. Usually absent. |
| Project | `./CLAUDE.md` at the project root | The wiki schema. Committed. |
| User | `~/.claude/CLAUDE.md` | Your defaults across every project. |
| Local | `./CLAUDE.local.md` | Project overrides you do not commit. |

Four, not three. Three different write-ups call it three scopes and every one of them
drops Local, which is the one that overrides Project.

Your wiki schema sits at Project scope, in the vault, and gets committed like any other
wiki file.

## Everything else

| Thing | Path | How it is invoked |
|---|---|---|
| Slash command | `.claude/commands/<name>.md` | Type `/<name>` in a session |
| Skill | `.claude/skills/<name>/SKILL.md` | The agent calls it by name |
| Subagent | `.claude/agents/<name>.md` | The agent dispatches it |
| MCP server | `.mcp.json` at the project root | Registered at session start |
| Hook | `.claude/settings.json` | Fires on a tool event |

Two of those trip people constantly.

`.mcp.json` goes at the project root. Not inside `.claude/`. It looks like it belongs
there and it does not.

Skills are invoked. Hooks are triggered. There is no such thing as a skill that fires
on save, and a post telling you to build one means a hook.

## What this repo does not ship

No `.claude/` directory at the repo root, and no `CLAUDE.md` there either. Both would
be live configuration: anyone opening a session inside a clone of this repo would
inherit the wiki schema as their project instructions and a slash command they did not
ask for.

So the schema ships at `wiki-skeleton/CLAUDE.md`, the MCP config ships as
`mcp.json.example`, and the two slash commands ship inside their chapter folders with a
`cp` line. Everything lands in the right place in **your** vault, and nothing lands in
a session opened in this one.

No hook config either. The `.claude/settings.json` schema has shifted across releases,
event names and matcher rules included, so anything printed here would be wrong in a
few months. `code.claude.com/docs/en/hooks` is the current copy.
