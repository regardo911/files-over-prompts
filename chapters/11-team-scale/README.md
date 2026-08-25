# Chapter 11: team scale

Same substrate, more than one person and more than one session.

## Three files, three sessions

The book's compressed version of the staged web is three stages, not five, because
most people will not finish five in a weekend. `brainstorm.html`, `plan.html`,
`verify.html`.

![Three sessions, two context walls](../../images/session-boundaries.png)

1. Session one: run `brainstorm-prompt.md`. Three approaches side by side, a radio
   button, a copy-as-decision-note button. Pick one, copy the note, close the session.
2. Session two: open a **new** session. Run the chapter 7 implementation-plan prompt
   with the decision note as project context. Close it.
3. Session three: open another new session. Run `verification-prompt.md` against both
   files.

The new-session boundary is the load-bearing part, not the file naming. Session two
has no memory of session one. Every assumption has to be written into the HTML, where
the next agent can disagree with it, instead of riding along in chat. Two agents
sharing chat memory start from the same wrong assumptions.

A note on the five-stage version you will see quoted around this pattern. The
`brainstorm, expand, mockup, plan, implement` chain and the five filenames that go
with it are the book's compression of a longer workflow, not a quotation. Build the
three; add stages when you have a project that needs them.

The verification prompt caps itself at seven gaps and says not to modify the other
files. Both constraints are worth keeping. A verification agent that rewrites the plan
is just a second planning agent.

## Three vaults

One person needs one vault. The split earns its overhead somewhere around week four,
or the day a client engagement arrives.

| Vault | Holds | Boundary |
|---|---|---|
| `~/wiki/personal/` | Your own context, PKM | Your user account only. `.gitignore` at the vault root lists `personal/`. Never on a shared remote. |
| `~/wiki/customer/<client-slug>/` | Sales and support, one folder per client | Read access per client. The agent reading one client's folder never reads another's. |
| `~/wiki/engineering/` | Code review and research | Team repo, committed and reviewed like any other config. |

Each vault gets its own `CLAUDE.md` and its own `memory-pack.md`. One Claude Code
install switches between them by working directory, and the schema file at that
directory root decides which vault the session is in.

Lint cadence splits too, which is the actual reason to do this. Customer weekly,
engineering per PR, personal Sunday evening. Three token bills, three failure modes,
none of them cascading into the others.

When an entry is ambiguous, copy it into both vaults. Redundancy across vaults is
fine. One entry in the wrong vault is what creates a leak.

## Without a terminal

The substrate does not require one. Notion as the wiki layer with the same `type`,
`source-path` and `ingested-at` properties, iOS Shortcuts as the memory injection
(that is Mechanism B from chapter 4), and Tolaria at `tolaria.md` as an optional
desktop app if Notion feels too cloud-locked.

Two honest limits on that path: automating the lint pass is harder without code, and
the multi-vault split means setting up a Notion database per vault by hand. Neither
stops the substrate from working.
