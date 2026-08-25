# Chapter 4: persistent memory

The wiki on disk is not memory. A fresh session starts blank and the entries you wrote
last week are not in it.

## What loads at session start

```
1. Managed CLAUDE.md  (org defaults your IT deploys; usually absent)
2. ~/.claude/CLAUDE.md (User scope, your defaults across projects)
3. ~/wiki/CLAUDE.md   (Project scope, the schema file from Chapter 3)
4. ./CLAUDE.local.md  (Local scope, project-specific overrides not committed)
5. The first message you type
```

Four scopes, not three. The one everybody misses is Local, and it is the one that
overrides Project.

![What is in context versus what is on disk](../../images/context-vs-disk.png)

Your wiki entries are not on that list. That is the whole chapter: the schema tells
the agent the wiki exists, and adding memory means putting who you are into one of
those five slots.

## Mechanism A, ship this one

Two files, one restart, no API key.

1. Append `claude-md-memory-pack.md` to the bottom of your vault `CLAUDE.md`. The last
   line of it is `@memory-pack.md`, which is the file-import syntax.
2. Copy `memory-pack.md` to your vault root and fill in every bracket.

`install.sh` does both, and leaves the memory pack unfilled because it is yours.

Keep it to twelve or fifteen lines. Half a page, edited weekly. Completeness is not
the goal; enough to know you across a session boundary is.

If the import does not fire, check three things: the memory pack sits in the same
directory as `CLAUDE.md`, the `@memory-pack.md` line is not inside a code block, and
your version of Claude Code supports `@`-imports at all. On an older release, have the
schema tell the agent to read the file with the Read tool instead.

## Mechanism B and C

`api-reference.md` holds the Notion and Anthropic request shapes for the phone-first
path (Mechanism B): endpoints, headers, which field is top-level. Both API keys stay
placeholders, because nothing in this repo calls either API.

`mcp.json.example` is Mechanism C. Rename it to `.mcp.json` at your vault root, not
nested under `.claude/`. The command and args stay as placeholders on purpose; the
install steps live in the `qmd` README at `github.com/tobi/qmd` and they change.

One thing worth knowing before you wire it: a newly registered MCP server does not
just start. It sits at `Pending approval` until you approve it in a Claude Code
session. Run `claude` in the vault and approve it there.

Ship A this weekend. Ship B as well if half your prompts start on a phone. C earns its
keep somewhere past fifty entries, and not before.

## The Tuesday Morning Test

Close the session. Get coffee. Open a fresh one in your vault and type exactly this:

```
who am I and what are we working on?
```

Five to fifteen lines back, naming your top project and the next action on it, with no
context typed. That is the checkpoint the whole substrate is judged on. A reply that
asks who you are means the import is not wired. A reply that is vague about the work
means the memory pack is too thin.

## PDFs

The question that shows up in every thread. Three things that help, none of which is a
fix: prefer EPUB where the publisher offers it, split a long PDF by chapter before
ingest so the agent gets five anchors instead of one, and pull out any figure the
argument depends on by hand, because text extraction drops it.

If a PDF will not yield, log it in the wiki with `status: ingestion-pending` and move
on. Not every source has to be in there.
