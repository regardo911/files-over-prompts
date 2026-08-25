# gotchas

things that actually went wrong putting this together, and what each one cost. mostly
useful if you are editing the repo rather than using it, except the first two.

## three files cannot take the header comment everything else has

every artifact in here opens with an html comment naming its chapter. three cannot.

`wiki-lint.md` and `maintenance-routine.md` both start with a yaml frontmatter block,
and claude code only parses frontmatter when the file's very first line is `---`. put
a comment above it and the `description:` silently stops being a description. in those
two, the citation sits under the closing `---`. if you edit either one, keep the
frontmatter on line 1.

`mcp.json.example` is worse, because json has no comment syntax at all. it shipped
with the header for about an hour and would have failed to parse the moment anybody
did the one thing you do with that file, which is rename it to `.mcp.json`. it now has
no header; its chapter citation lives in the chapter README instead.

worth saying out loud: apply a convention to every file in a repo, and sooner or
later you hit one that cannot take it. nothing in a markdown repo warns you when
that happens.

## --force overwrote your CLAUDE.md and then said it hadn't

first working version of `install.sh` only appended the chapter 4 memory-pack import
when it had *created* `CLAUDE.md`. run it with `--force` over an existing vault and it
would overwrite the file, skip the append, and then print "your CLAUDE.md was left
alone", which was flatly untrue about a file it had just replaced.

caught by running `--force` twice instead of reading the branch. the fix is
one line: the flag is set whenever the file is written, not only when it is new. cost
me about ten minutes, and it would have cost somebody a memory pack that never fired.

## the hand-written sample patch did not apply

`chapters/08-code-review/fixtures/sample.patch` was hand-typed the first time, hunk
headers included. `git apply --stat` said:

```
error: corrupt patch at line 106
```

hand-counting `@@ -1,16 +1,24 @@` is a waste of a life. the fixture is now generated
by writing the before and after files out and running `git diff` over them, so the
headers are right by construction. it passes `git apply --check`.

this one matters for the chapter more than for the repo: chapter 8's named
catastrophic failure is an annotation pointing at a line that does not exist, and a
fixture that is not a real diff cannot demonstrate that.

## three of the templates came out of the book with the closing fence attached

the artifacts in here were transcribed out of the manuscript by line number rather
than retyped, so nothing got quietly improved on the way in. three of the ranges were
off by one on the end and swallowed the closing ``` of the code block:
`wiki-skeleton/CLAUDE.md`, `chapters/04-persistent-memory/memory-pack.md`, and
`mcp.json.example` all ended with a stray fence line.

it is invisible unless you look, because a trailing ``` in a markdown file renders as
nothing much. what caught it was asserting that the line *before* and the line *after*
every range is a fence, which is a different question from whether the extraction ran.
the exit code was 0 the whole time.

`check.sh` now carries a hash for each of these 22 files. it's not there to catch a
malicious edit, it's there to catch a helpful one.

## check.sh demanded that the reader's vault exist inside the repo

first version parsed the whole README copy table and required every path in it. the
right-hand column of that table is where things go in *your* vault, so it went looking
for `source/` and `.claude/commands/` inside the repo and failed a repo that was fine:

```
FAIL  copy table names paths that are not here: raw/ source/ .claude/commands/ source/
```

scoping it to column 3 fixed that and immediately broke differently, because the
chapter map further down the README also has rows starting `| 3 |`, and its third
column mentions `design-system.html`, which is a file the reader generates and this
repo does not ship. so: scope to the copy table's rows, then to column 3. two fixes
for one check, and the second bug was created by the first fix.
