# Chapter 7: plans, reports, explainers

The premise, in one line from the article the chapter is built on: nobody reads a
300-line markdown plan, including the person who asked for it.

## Three artifacts, three prompts

| File | Produces | Fill in |
|---|---|---|
| `implementation-plan-prompt.md` | `~/wiki/plans/<project-slug>.html` | project, goal, constraints, out of scope |
| `status-report-prompt.md` | `~/wiki/reports/status-week-of-now.html` | nothing; it reads your `wiki/account-*.md` entries |
| `explainer-prompt.md` | `~/wiki/explainers/<feature-slug>.html` | the feature name and its named mechanism |

All three open with the pin line. All three go in `~/wiki/source/` so next quarter's
project reuses them with three fields swapped.

Open the plan prompt and count the words before the pin line. The prompt that produces
a full feature plan with a timeline, a data-flow diagram and a risk table is
thirty-five words long, and everything the file adds under it is your project context.
The instinct to write a six-hundred-word prompt with headers and constraints is the
same instinct that turns a throwaway artifact into a template.

## Success looks like

The plan produces a milestones timeline, a data-flow section with an inline diagram,
one or two mockups, a risky-code block with two or three snippets, and a risk table of
three to five risks tagged green, yellow or red. Somewhere between 500 and 1,200 lines
depending on the project.

The status report produces a five-prospect grid, a bar chart by stage, and a
what-changed log, on one page with no scrolling.

The explainer produces a flow diagram, three or four annotated snippets, and a gotchas
box at the bottom.

The checkpoint in all three cases is a person, not a file. You send it, somebody who
did not write it reads it, and what comes back engages with a specific thing on the
page. An emoji means it is still a document.

## The one to watch for

The status report prompt ends with this line and it is load-bearing:

```
Do not invent prospect names, dates, or counts. Use only what is in
the wiki entries.
```

Without it the agent fills the grid with fictional prospects to make the page look
fuller, and a report that is half invented is worse than no report. The plan prompt
has the same failure in a different costume: a risk table with rows like
`latency: <100ms` and no source is the agent making up numbers. Re-prompt with "only
list risks I would actually be tracking."

## On your own work

The status report scaffold transfers by swapping section names. Code review becomes
what landed, what is stuck, what is at risk. Support becomes what came in, what
cluster it belongs to, what recurs. Research becomes what was read, what was tested,
what is next. Same three-section shape, different nouns.

The explainer is worth running against whatever feature somebody asks about on Slack
once a month. That recurring question is the signal that the artifact will compound.
