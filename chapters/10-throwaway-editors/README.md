# Chapter 10: throwaway editors

Three editors, three prompts, one export button each. This is the folder most readers
open first.

## The three editors

**Triage board.** `triage-template.md`. Paste your list, get draggable cards across
four columns, drag them, click copy as markdown. The export is a four-section list with
a one-line rationale per bucket, which pastes straight into a plan or back into the
next prompt.

**Feature flag editor.** `feature-flag-editor-prompt.md`. Paste a config, get a form
grouped by area with dependency warnings, toggle something, click copy diff. The
export is only the changed keys, not the whole config.

`fixtures/flags.sample.json` is a SYNTHETIC config with twenty flags and three pairs
that are already broken, so the dependency warning has something to fire on the moment
the editor loads. If your own config is not handy, start there.

**Prompt tuner.** `prompt-tuner-prompt.md`. Paste a prompt and three sample inputs,
get a side-by-side editor with the slots highlighted and the samples re-rendering
live. If the first generation skips the token counter, ask for it again. Insist.

The counter is a rough budget signal, usually word count or characters over four. It
is not a real tokenizer and it will not predict your bill. It is there to show you a
template getting longer instead of sharper.

If you do not have a prompt worth tuning, use `wiki-ingest.md` from chapter 3. It has
slots, you will edit it more than five times, and you have three sample inputs sitting
in `raw/`.

## Don't parameterize the columns

`Now / Next / Later / Cut` stays hard-coded. That is not an oversight in the template
and it is not something to improve.

The engineer reflex is to make the triage board work for any list of items. That
means generic column names. And it means you translate your own thinking into the
tool's vocabulary every time you use it. Chapter 10 calls generalising those columns
Failure 1 of the chapter.

Next week you might triage with different categories. Generate a new editor with the
new categories. That is faster than the parameterized version every single time.

If you build the same editor three weeks running, then abstract. Not before.

## The gate

Three boxes before you trust an editor or send it to anybody:

1. Purpose-built for this task, not parameterized for reuse.
2. At least one diagnostic that catches the failure you are most likely to hit.
3. An export in the format you actually paste somewhere next.

Two boxes is an editor to re-prompt. One box is an editor to throw away and regenerate.

The diagnostic only shows up if you ask for it. The chapter opens on a prompt tuner
built without a token counter, used for three days, and a prompt that got longer the
whole time with no signal that it was happening.

The wrong export format is the sneakier one. It seems to work right up until the
moment you need the output and it is JSON when your project plan wanted markdown.

## The meta-pattern

`editor-template.md` is the shape all three share, with two slots to fill: the task,
and the diagnostic. Everything else stays as printed. The next editor you need is one
paragraph away.

Regenerate on a real schema change, archive otherwise. Most people settle at five to
ten editors after a month. Past ten, prune.
