<!-- Chapter 5, the two lint reports the book prints. Both are BOOK EXCERPTS. Neither is a run of your wiki, or of ours. -->

# What the report looks like

## A clean run

A five-entry wiki that has not had time to drift. The one orphan is the finding, and
it is a decision rather than an error: link it, archive it, or leave it alone.

```
# Wiki Lint Report
## Frontmatter issues
- None.
## Stale claims
- None.
## Contradictions
- None.
## Orphan pages
- concept-chunking-with-overlap.md  (no inbound links from other wiki entries)
```

## A run with drift in it

Same command, a real wiki at week eight. The book puts about twenty minutes on
resolving this one, and the contradiction is the row that would otherwise have gone
into a client proposal.

```
# Wiki Lint Report
## Frontmatter issues
- account-globex.md: missing `ingested-at`.
## Stale claims
- concept-rag-evaluation.md: source-path arxiv-2410-12345.md mtime is 6 weeks newer than entry's ingested-at.
- module-auth-service.md: source-path pr-12389-token-rotation.md was deleted (PR closed).
## Contradictions
- account-acme.md vs q4-pipeline.md: renewal date is "November 14" in one, "November 21" in the other.
## Orphan pages
- concept-prompt-caching.md
- person-thariq.md
```
