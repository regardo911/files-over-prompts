# Chapter 5: lint and retrieval

One wrong summary on ingest gets cited by four entries, which get cited by four more.
By the time anyone notices, the fix is not one file.

## Install it

`wiki-lint.md` is a slash command, not a script. It goes where Claude Code looks for
slash commands, which is not where your wiki lives:

```
cp chapters/05-lint-and-retrieval/wiki-lint.md ~/.claude/commands/wiki-lint.md
```

Or project scope, at `.claude/commands/wiki-lint.md` inside the vault. `install.sh`
does the project-scope version for you. Then, in a session opened in your vault:

```
/wiki-lint
```

It reads every file in `wiki/*.md` and prints a report under four headings. It does
not fix anything. That is deliberate: the human decides which orphan gets linked and
which gets archived.

## What it checks

Karpathy names three lint targets. This one runs five.

1. Frontmatter completeness. Every entry has `type`, `source-path`, `ingested-at`.
2. Cross-reference validity. Every `[[wiki/<filename>]]` points at a file that exists.
3. Stale claims. Raw source newer than the entry's `ingested-at` means re-ingest.
4. Contradictions. Two entries, one fact, two answers.
5. Orphan pages. No inbound links. `index.md` does not count as one.

`sample-reports.md` shows what the output looks like on a five-entry wiki and on a
real one at week eight. Both are excerpts from the book. Neither is a run of your
wiki, or of ours.

## Retrieval numbers

Three numbers to start from, and the bad default they replace:

| Setting | Start at | Why |
|---|---|---|
| Chunk size | 1,000 tokens | Two paragraphs of dense prose, or one short section of a paper |
| Overlap | 100 to 200 tokens, 10 to 20 percent | A fact on a chunk boundary now lives in both chunks |
| Retrieval-k | 3 to 5 | More than that and the context fills with marginal results |

The named bad default is k=10 with zero overlap. That is the configuration that
produces the "why is retrieval noisy" complaint.

If you wired `qmd` in chapter 4, its chunk size and overlap fields go to 1,000 and
150. If you are on Mechanism A, none of this matters yet. Chunking starts to bite
somewhere past fifty entries.

## What it costs

The book prices a fifty-entry wiki at roughly $0.11 a pass on Sonnet, using published
per-token pricing at the time it was written: 25,000 input tokens plus 2,500 output.
Weekly comes to about $0.50 a month. Daily is about $3.30.

Those are the book's numbers at the book's stated prices. Prices drift, so treat the
arithmetic as the durable part and the rate as an input you check.

The optimization that changes the shape of the bill is delta-lint: re-check only the
entries whose `ingested-at` moved since the last pass, plus anything linking to one.
Full lint scales with wiki size. Delta lint scales with how much you wrote this week.
Past a hundred entries, switch.

## Skill or hook

There is no Claude Code primitive that is "a skill that fires on save." Posts that
tell you to build one mean a hook. Skills are user-invocable and live at
`.claude/skills/<name>/SKILL.md`. Hooks are event-triggered and live in
`.claude/settings.json`.

This repo ships no hook config. The schema for it has shifted across releases and any
version printed here would be wrong within a few months, so copy a current example
from `code.claude.com/docs/en/hooks` if you decide you want the always-on cost.

Run the slash command for a month first. Then decide.
