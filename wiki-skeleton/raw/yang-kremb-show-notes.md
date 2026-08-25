<!-- SYNTHETIC. Written for this repo so chapter 3's first BUILD STEP has something to
     ingest before you have material of your own. This is not a real episode and it is
     not a transcript of anybody. The filename is the book's, so the chapter 3 prompt
     runs against it unchanged. Delete it once you have your own show notes. -->

# Show notes: building a Personal AI OS in a weekend

Episode length 58 minutes. Host and one guest. Published show notes, lightly edited.

## Segment 1 (0:00 to 9:30) The re-explaining tax

Guest opens on the thing that pushed them into this: five paragraphs of project
context typed at the start of three sessions in one week. Frames it as a tax rather
than a workflow problem. Host pushes back once, asks whether a longer context window
just solves it. Guest says no, because the context window is per session and the
problem is across sessions.

## Segment 2 (9:30 to 24:00) Two folders and a file

Guest walks their own directory. Raw sources in one folder, agent-written entries in
another, one schema file at the root that the agent reads at session start. Says most
write-ups of this pattern describe three folders and that this is the single most
common way people set it up wrong.

Host asks how big the schema file is. Guest says roughly forty lines and that it has
not grown in two months.

## Segment 3 (24:00 to 39:00) EPUB, PDF, and what does not ingest cleanly

Fifteen minutes on document formats, three separate points made. Guest prefers EPUB
where the publisher offers it, because chapters are addressable and a table of
contents is real. Says PDFs are text painted at fixed positions with no structure
underneath. Recommends splitting a long PDF by chapter before ingest rather than
dumping the whole file into one context window. Notes that figures do not survive
text extraction and have to be pulled out by hand.

Host asks about Calibre. Guest says conversion loses fidelity every time and that a
figure-heavy PDF will lose at least one figure.

## Segment 4 (39:00 to 51:00) What breaks after week three

Guest names two failures from their own first build. First: no lint pass, so a wrong
summary sat in the wiki for ten days and turned up in three answers before anyone
noticed. Second: files with no schema, so every session opened with the human telling
the agent which file to read.

Host asks what the fix was. Guest says the schema file, and that once it existed the
agent stopped asking which file to read.

## Segment 5 (51:00 to 58:00) Cost and maintenance

Short segment. Guest puts a weekly health-check pass at well under a dollar a month
at personal scale and says the number stops being trivial somewhere in the hundreds
of entries. Recommends only re-checking entries that changed since the last pass.

## Links mentioned

The guest's own vault is private and not linked. No repository was named on air.
