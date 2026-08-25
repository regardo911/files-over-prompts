# Chapter 8: code review

A diff is two-dimensional. A call graph is two-dimensional. Markdown flattens both and
makes the reviewer rebuild the spatial layer in their head.

## The prompt

`pr-review-prompt.md`. Two things to supply: a patch file, and the part of the change
you are least confident about.

```
gh pr diff <number> > pr.patch
```

Then paste the prompt with your focus topic swapped in. Out comes an HTML file with
the diff rendered, margin notes on specific lines, severity tags (red blocking, yellow
question, green nit), jump links, and a deep dive on whatever you named.

Save the prompt to `~/wiki/source/pr-review-prompt.md`. It is the one you re-run most.

## The fixture

`fixtures/sample.patch` is a SYNTHETIC diff, four files, readable end to end. Use it
if you have no PR handy or no `gh` installed. It is the diff for the same change as
the chapter 3 fixture `pr-12345-streaming-fix.md`, so you can run the module map and
the PR review against one story and compare what each one surfaces.

Read the patch first. Not skim it. The reason is the third failure below.

## Three ways this goes wrong

**No focus topic.** The agent has nothing to prioritize, so it summarizes the diff in
prose and tags everything green. The artifact looks fine and teaches nobody anything.
Name a topic even if the topic is "I want to check the test coverage is enough."

**Every tag is yellow.** The agent is hedging because it does not have enough context
to make a call. Attach the test file, the file the change depends on, the previous PR
that touched this code. If you cannot get a red or a green out of it, the explainer is
not going to beat a normal review.

**Annotations point at lines that do not exist.** This is the one that ends the
practice on your team. It happens when the agent did not actually read the diff, or
read a stale copy. Verify the first finding by clicking through to the line. If it
does not match, throw the file away and re-run with the patch attached explicitly.
There is no salvaging a review with a phantom annotation in it, because the colleague
who finds one will not open the next.

Expect to bin the first one and re-run with tighter context. The second usually works.

## The module map

`code-tour-prompt.md`, pointed at a directory instead of a diff. Boxes and arrows, the
hot path highlighted, entry points listed, two sentences per major file.

It holds up to about fifteen files. Past that the graph gets noisy and the value
drops, so split into sub-modules and generate one per sub-module. Three small graphs
beat one large one.
