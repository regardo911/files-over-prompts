<!-- Chapter 3, the schema file. Karpathy layer three: a file, not a folder. Verbatim from the book. This belongs at the root of YOUR vault, never at the root of a code repo. -->

# Wiki schema

This directory is a Personal AI OS following the Karpathy llm-wiki pattern.

## Layout
- raw/      Read-only input documents (PDFs, transcripts, articles).
- wiki/     Agent-owned markdown entries. You both read and write these.
- source/   Normalization templates the agent reads before ingesting raw.
- This file (CLAUDE.md) is the schema.

## Conventions
- Wiki entry filenames are kebab-case and prefixed by type: account-*, concept-*, issue-*, module-*, person-*.
- Every wiki entry has a frontmatter block with `type`, `source-path`, and `ingested-at`.
- Cross-references use [[wiki/<canonical-filename>]] not free-form aliases.

## Session start
On every new session:
1. Read wiki/index.md (if it exists).
2. Ask me which of the five use cases this session is about (PKM, sales, support, code review, research).
3. Wait for me to name an entry or a raw file before reading deeply.

## When ingesting
- Read source/wiki-ingest.md first.
- Read the named raw file.
- Produce the wiki entry.
- Update wiki/index.md with the new entry's link.
