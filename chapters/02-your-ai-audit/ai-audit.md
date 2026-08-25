<!-- Chapter 2, the ten-question audit. The book prints these in prose and walks 1, 4 and 7 in full; this is the same ten in worksheet order so you can answer down the page. -->

# Your AI Audit

Ten questions about the notes you already have. Answer them in writing, or paste the
list into Claude Code and ask it to run them against ten random files in your vault.

The output is not a score. It is a list of the four rules you are weakest on. Take
that list into chapter 3 and build your first entries against your weak rule, not
your strong one.

The four rules the audit is measuring you against:

1. Explicit anchors, not aesthetic flow.
2. One fact per line, not woven prose.
3. Redundancy is a feature, not a bug.
4. Links point at concepts, not at vibes.

Twenty minutes, start to finish.

---

**Question one.** Pick the most-edited file in your vault from the last 30 days. If
you handed it to Claude Code right now and asked "who is the main subject of this
file and what is the open question on it," could it answer correctly from the file
alone, in under 100 tokens?

> Walked in full in the book. If yes, that file is in writer-mode. If no, the answer
> requires the agent to read three other files or know context you have in your head,
> which means it is in reader-mode. Most readers fail this question on the first try.

**Question two.** Open the file you edited most recently. Does its first line name the
canonical subject, or does it open mid-thought? Mid-thought is reader-mode.

**Question three.** Pick any note with a paragraph longer than four lines. Count the
distinct facts buried in that paragraph. More than two and the agent has to
disambiguate, which costs tokens and introduces error.

**Question four.** Find one note where you used a metaphor or a nickname for
something. If you removed that note from your vault and asked the agent to find the
underlying concept, would it find it?

> Walked in full in the book. Reader-mode lets you nickname things; writer-mode
> requires the canonical name to appear in the file. The fix is usually adding one
> explicit line: "This note is about <canonical name>" at the top.

**Question five.** Name one fact that matters to you this week: a renewal date, a
deploy window, an open question. How many files in your vault contain it? If the
answer is one, you are one bad retrieval away from losing it.

**Question six.** Open five links in your vault. How many point at a page whose title
is a stable concept (Account-Acme) rather than a mood (Cool customers I want to keep)?

**Question seven.** Open three files in your vault at random. Count how many of them
have a header structure deeper than two levels.

> Walked in full in the book. If zero, you are leaning entirely on the file system to
> provide structure, which works for human reading and fails for the agent's
> retrieval. Writer-mode files have explicit headers because the agent uses them as
> anchors.

**Question eight.** Count how many notes have a frontmatter block naming a type and a
source. If the answer is zero, the agent has no way to filter your vault by kind of
thing, so every query reads everything.

**Question nine.** Find a note that says "last week" or "yesterday." Would the agent
know what date that means today? Relative dates are reader-mode; absolute dates are
writer-mode.

**Question ten.** Find two notes that disagree about the same fact. If you cannot find
any in ten minutes, that is not proof there are none. It is proof you have no way to
look. That gap is what chapter 5's lint pass fills.

---

Weakest rule: ______________________

Build your first two entries in chapter 3 against that one.
