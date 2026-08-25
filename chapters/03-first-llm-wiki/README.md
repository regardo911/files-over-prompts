# Chapter 3: your first LLM wiki

The heaviest folder in the repo, because chapter 3 is the heaviest chapter. Five
entries on disk by lunch.

## Two folders and a file

```
mkdir -p ~/wiki/raw ~/wiki/wiki
touch ~/wiki/CLAUDE.md
```

That is Karpathy's whole structure. `raw/` holds input documents the agent reads and
never edits. `wiki/` holds entries the agent writes. `CLAUDE.md` is the schema, and
the schema is a file, singular, not a folder. Almost every write-up of the pattern
gets that last part wrong and describes three folders.

Then the book's own fourth layer, which is not in Karpathy's gist:

```
mkdir ~/wiki/source
```

`source/` holds the prompt templates you re-run. Take it or leave it. If you want to
stay strictly inside the gist, skip that third command and keep templates inside
`wiki/` instead. The rest of this repo assumes you ran it.

`./install.sh ~/wiki` from the repo root does all three, plus the schema file, plus
the templates.

## The ingest template

`wiki-ingest.md` is the file every entry calls. Two slots: the raw path, and the
source type. The source type is a closed set of five and coining a sixth is how you
end up with a wiki the agent cannot filter:

```
prospect-transcript | paper-abstract | ticket-archive | pr-description | personal-note
```

Every entry it produces has an H1 naming the canonical subject, a frontmatter block
with `type`, `source-path` and `ingested-at`, one fact per line, and an "Open
questions" section at the bottom. Filenames are kebab-case and prefixed by type:
`account-`, `concept-`, `issue-`, `module-`, `person-`. Cross-references use
`[[wiki/<canonical-filename>]]`, never a free-form alias.

## The five entries

Five domains, so you can watch the same template hold across all of them. The raw
inputs ship in `wiki-skeleton/raw/` and `install.sh` copies them into your vault.
Every one is SYNTHETIC and says so at the top. Delete them once you have your own.

| Domain | Raw input | Entry it produces | Source type |
|---|---|---|---|
| PKM | `yang-kremb-show-notes.md` | `concept-personal-ai-os.md` | `personal-note` |
| Sales | `discovery-acme-q3.md` | `account-acme.md` | `prospect-transcript` |
| Support | `tickets-login-failures-bundle.md` | `issue-login-failures-safari.md` | `ticket-archive` |
| Code review | `pr-12345-streaming-fix.md` | `module-streaming.md` | `pr-description` |
| Research | `abstract-arxiv-2410-12345.md` | `concept-chunking-with-overlap.md` | `paper-abstract` |

One Claude Code session in your vault, five prompts of this shape:

```
Read source/wiki-ingest.md. Read raw/discovery-acme-q3.md.
Source type is prospect-transcript. Write the wiki entry to wiki/account-acme.md.
```

`wiki/index.md` shows up as a roll-up when you re-ingest. It is a table of contents,
not an entry, so it never counts toward the five.

## Checkpoint

Open the five files. Each one has an H1, a frontmatter block, and an "Open questions"
section. Then ask the agent, in the same session:

```
Read wiki/account-acme.md. In under 50 words, who is the contact and what is the
next action?
```

A correct answer with nothing re-pasted is the pass. A vague one means the entry is
too loose; re-ingest it.

## When an entry comes out wrong

Chapter 3 names five first-pass defects and each has a different fix. Reading them
before you inspect your own five is faster than discovering them ten days later:

- The PKM entry over-summarizes, so the agent fills the gaps it left. Leave the gaps
  visible instead.
- The sales entry has everything except the next action. Last line is always
  `Next action: <verb> <owner> <deadline>` or the entry is not ready.
- The support entry carries half a page of paraphrased ticket text. That is the "no
  quotes longer than 2 sentences" rule in the template not being enforced.
- The code review entry is a PR summary instead of a module map. It should say what
  the module does and where the hot path runs, not what the diff changed.
- The research entry has no `source-path`, so six weeks later you cannot find the
  paper. Chapter 5 turns that one into a lint rule.

Three good out of five on the first pass is normal. Re-ingest the two.

## Your own material

The fixtures exist so you are not blocked. They are not the point. The moment you
have a real transcript, a real ticket bundle or a real PR description, drop it in
`raw/` and run the same prompt at it. The template does not change; the input does.
