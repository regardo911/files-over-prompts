<!-- Chapter 7, BUILD STEP B. Verbatim from the book. The last line is the anti-hallucination guard; cutting it is how you get a report full of invented prospects. -->

Pin: ~/wiki/design-system.html as the visual reference.
Read all files matching wiki/account-*.md.

Build a weekly sales pipeline status report as a single HTML artifact
at ~/wiki/reports/status-week-of-now.html.

Sections:
1. Top row: a 5-prospect status grid. Each prospect is a card with:
   prospect name, status (green/yellow/red), last-touched date,
   next action, blocker if any.
2. Middle row: a small bar chart of prospects by conversion stage.
3. Bottom row: a 3-bullet "what changed this week" log, pulled from
   any wiki entry's frontmatter updated-at field.

Make the layout single-page, no scrolling required. Optimize for a
60-second skim by someone who has not opened the wiki this week.

Do not invent prospect names, dates, or counts. Use only what is in
the wiki entries.
