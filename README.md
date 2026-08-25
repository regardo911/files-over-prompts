# Files Over Prompts

**An LLM Wiki on your disk, a memory pack the agent reads before you type, and every
prompt and template the book prints, ready to copy into your own vault.**

![How the chapter folders feed the seven deliverables, and what pins the design system](images/hero.png)

In plain words: this is a folder of markdown files you copy onto your machine. A couple
of them tell Claude Code how your notes are laid out. The rest are prompts you paste in
to make things. Two words are about to show up a lot, **wiki** (a folder the agent
writes notes into) and **memory pack** (a short file about you that it reads at the
start of every session), and you don't need to understand either one yet. Pick the
line below that sounds like you.

## Start here

### "I just finished the book and I want the files"

```
./install.sh ~/wiki
```

Creates `raw/`, `wiki/` and `source/`, drops the schema file at the root, puts the
thirteen templates in `source/`, installs `/wiki-lint` and `/maintenance-routine`, and
copies in five sample sources so chapter 3 runs before you have material of your own.
It prints every path it touched.

Then fill in `~/wiki/memory-pack.md` and ask a fresh session `who am I and what are we
working on?`

### "I already have a vault, or a notes directory I care about"

Look before you leap:

```
./install.sh --dry-run ~/notes
```

That prints what it would write and what it would leave alone, and changes nothing.
Run it without `--dry-run` when the list looks right. Files that already exist are kept
as they are unless you pass `--force`. The wiki layer is additive; it sits next to what
you already have rather than converting it.

### "I want to do it by hand, the way the book does"

Three commands, exactly as chapter 3 prints them:

```
mkdir -p ~/wiki/raw ~/wiki/wiki
touch ~/wiki/CLAUDE.md
mkdir ~/wiki/source
```

Then work down the copy table. The installer is a shortcut, not a replacement, and
doing it by hand is how you find out that the schema layer really is one file.

## Copy table

Everything in this repo, and where it belongs in your vault.

| Ch | Copy this | To |
|---|---|---|
| 2 | `chapters/02-your-ai-audit/ai-audit.md` | your vault root |
| 3 | `wiki-skeleton/CLAUDE.md` | your vault root, as `CLAUDE.md` |
| 3 | `wiki-skeleton/raw/` | `raw/`, five SYNTHETIC sample sources |
| 3 | `chapters/03-first-llm-wiki/wiki-ingest.md` | `source/` |
| 4 | `chapters/04-persistent-memory/memory-pack.md` | your vault root |
| 4 | `chapters/04-persistent-memory/claude-md-memory-pack.md` | appended to your `CLAUDE.md` |
| 4 | `chapters/04-persistent-memory/mcp.json.example` | vault root, renamed `.mcp.json` |
| 5 | `chapters/05-lint-and-retrieval/wiki-lint.md` | `.claude/commands/` |
| 6 | `chapters/06-design-system/design-system-prompt.md` | `source/` |
| 7 | `chapters/07-plans-reports-explainers/` | `source/`, three prompts |
| 8 | `chapters/08-code-review/` | `source/`, two prompts and a sample patch |
| 9 | `chapters/09-design-artifacts/` | `source/`, two of the four |
| 10 | `chapters/10-throwaway-editors/` | `source/`, two of the four, plus a sample config |
| 11 | `chapters/11-team-scale/verification-prompt.md` | `source/` |
| 12 | `chapters/12-maintenance/maintenance-routine.md` | `source/` and `.claude/commands/` |

The book gives thirteen of these a home in `source/` by name, and `install.sh` puts
exactly those thirteen there. The rest never get a save path in the book, so they stay
in the clone until you decide where you want them.

## Chapter map

| Ch | What you end up with | Run | Done when |
|---|---|---|---|
| 2 | The rule you are weakest on | `ai-audit.md`, by hand or at the agent | You can name one of the four rules |
| 3 | Five wiki entries, one per domain | `wiki-ingest.md`, five times | The agent answers a question about an entry without re-reading the raw |
| 4 | The agent knows you across sessions | Fill `memory-pack.md`, restart | `who am I and what are we working on?` comes back right |
| 5 | Drift caught before it spreads | `/wiki-lint` | A report with findings you would not have caught by eye |
| 6 | `design-system.html` | `design-system-prompt.md` | It opens in a browser and the swatches copy |
| 7 | A plan, a status report, an explainer | Three prompts in that folder | Somebody who did not write it responds to something specific in it |
| 8 | A PR review and a module map | `pr-review-prompt.md`, `code-tour-prompt.md` | Every annotation points at a line that exists in the diff |
| 9 | Variants, a prototype, a flowchart, a deck | Four prompts, over a Saturday | A non-engineer finds the right slider without asking |
| 10 | Three throwaway editors | Three prompts in that folder | Each one exports in the format you paste next |
| 11 | A three-file project web, verified | `brainstorm-prompt.md`, then chapter 7's plan prompt, then `verification-prompt.md` | The verification agent names a gap you had not seen |
| 12 | A weekly routine and a shorter keep-list | `/maintenance-routine` | You have retired something |

Chapter 1 has no folder. It is the chapter that names the seven deliverables, and those
are what the map above adds up to.

## What it needs

Claude Code, a terminal, and a browser. Nothing else. No account here, no key here, no
package to install.

The prompts run in **your** Claude Code, against **your** files, and what comes out is
yours. Nothing in this repo tests what the agent produces from them, and nothing here
simulates an agent run. `install.sh` and `check.sh` are POSIX shell and run offline
with no key.

One honest line about money: the lint pass in chapter 5 is a real call against your own
account. The book prices a fifty-entry wiki at roughly $0.11 a pass and about $0.50 a
month at a weekly cadence, using the per-token rates published when it was written.
Those are the book's numbers at the book's prices, and prices drift.

## Why this repo ships no code

Because the book doesn't. Twelve chapters, and the reader never writes a line in any
language. The thing the back cover calls a wiki lint script is a markdown slash
command, and chapter 6 turns down the chance to build a `/html` skill in as many words.

Shipping a Python program that lints your wiki, counts your tokens or validates your
frontmatter would change your job from *use these prompts* to *run and maintain our
software*, and it would contradict the one chapter that exists to argue against exactly
that instinct.

The two shell scripts here are the exception that proves it. `install.sh` copies files.
`check.sh` checks that this repo has not rotted. Neither touches your wiki's contents.

One more piece of honesty about the structure. Karpathy's pattern is two folders and a
file: `raw/`, `wiki/`, and `CLAUDE.md`. The `source/` folder that holds all these
templates is the book's own fourth layer, not his. It is useful and it is not in the
gist, and if you want to stay strictly inside the gist, keep your templates inside
`wiki/` instead. Nothing else changes.

## Gotchas

`GOTCHAS.md` has the things that actually bit while this was being put together, with
what each one cost. The short version: two of these files are live Claude Code
configuration, and where you put them decides whether they do anything at all.

## Contributing

Corrections welcome, especially anywhere a file here has drifted from what the book
prints. Open an issue with the chapter and the line. New prompts are a harder sell:
the set here is what the book teaches, and a repo that grows past its book stops being
a companion to it.

## License

MIT. See `LICENSE`.

Educational software that accompanies the book, provided as-is, with no warranty.
