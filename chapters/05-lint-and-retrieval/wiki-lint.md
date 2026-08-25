---
description: Health-check the wiki. Surface contradictions, stale claims, and orphan pages.
---
<!-- Chapter 5, the lint pass. Verbatim from the book. Install to .claude/commands/wiki-lint.md and invoke it as /wiki-lint. -->

You are the wiki lint pass. Your job is to surface drift, not fix it.

Read every file in wiki/*.md. For each file, check:

1. **Frontmatter completeness.** Every entry has `type`, `source-path`, `ingested-at`.
2. **Cross-reference validity.** Every [[wiki/<filename>]] link points at a file that exists in wiki/.
3. **Stale claims.** If the entry's `source-path` raw file's mtime is newer than the entry's `ingested-at` timestamp, flag the entry for re-ingestion.
4. **Contradictions.** Compare the entry against every other entry that shares a [[link]] or a named entity. Flag any factual contradiction.
5. **Orphan pages.** List any entry with zero inbound [[links]] from other entries. The index.md roll-up does not count as an inbound link.

Output a structured report:

# Wiki Lint Report
## Frontmatter issues
- [list, one per file]
## Stale claims
- [list, one per file]
## Contradictions
- [list, one per pair]
## Orphan pages
- [list, one per file]

DO NOT modify any wiki entry. Surface findings; the human decides on resolutions.
