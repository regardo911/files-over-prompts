# Chapter 12: maintenance

The chapter that tells you which of the seven deliverables to stop maintaining.

## The audit

Walk the seven and mark each one keep, retire or scale. The book's own answers, for
comparison: wiki keep, memory injection keep, lint pass keep with a weekly commitment,
design system keep, plans and reports audit, PR review and module map audit, editors
keep whichever you used after the build step.

The ones worth arguing with are the audits. Most people keep the status report and
retire the implementation plan until a real project calls for it.

Chapter 9's four design artifacts and chapter 11's three-file web are deliberately not
on the list. Both are per-project, regenerated rather than maintained.

If you cannot commit to a weekly lint, retire the substrate back down to five entries.
Without lint, entries drift, and a drifted wiki is worse than no wiki because it is
confidently wrong in front of somebody.

## Install the routine

`maintenance-routine.md` is a slash command with four dated actions in it. Sunday lint,
Monday memory pack, Wednesday spot-read one entry against its raw source, Friday
archive anything cold for 90 days into `wiki/archive/`.

Chapter 12 says to write it to `~/wiki/source/maintenance-routine.md`. Do that, keep
your copy there, and also put a copy where slash commands are actually discovered:

```
cp chapters/12-maintenance/maintenance-routine.md ~/.claude/commands/maintenance-routine.md
```

A file in `source/` is a template. Only the copy under `.claude/commands/` makes
`/maintenance-routine` a thing you can type. `install.sh` writes both, for that reason.
The book's own convention says the same thing about `wiki-lint` two chapters earlier.

## When you stall

Four stalls, four recoveries, none of them a restart.

- **Two weeks of no lint.** Run it once and resolve only the contradictions. Ignore
  the orphans and the frontmatter gaps this round. A contradiction is the only finding
  that produces a confidently wrong answer in front of somebody else.
- **A stale memory pack.** Open it, delete every line that is no longer true, add
  nothing. Five accurate lines beat fifteen half-stale ones, and deleting is fast
  enough that it actually happens.
- **Drifted back to markdown.** Pick the one artifact you generate most often, usually
  the status report, and re-run its prompt with the pin line. One artifact, not five.
- **A month without opening the wiki.** Shrink instead of restarting. Archive
  everything except the five entries you would rebuild from scratch if you lost them.
  A five-entry wiki you read beats a sixty-entry wiki you avoid.

The rule under all four: if the plan to get back on track is bigger than an hour, it is
a second project and you will stall on that one too.
