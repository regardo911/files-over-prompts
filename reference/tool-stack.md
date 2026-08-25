<!-- Appendix A as links. The book has the full page; this is the clickable version, plus the three details that actually bite during setup. No star counts and no install counts anywhere on this page: a number in a repo goes stale exactly the way a number in a book does. -->

# Where the substrate can live

Five paths. Pick one. The directory structure does not change when the substrate does,
which is the point of the whole pattern.

## Plain filesystem

Any text editor plus `git init`. Nothing to install. Most portable, least pretty. If
you spend the day in a terminal this is the fastest setup and it is what the book runs.

## Obsidian

`https://obsidian.md`. Point the vault root at your wiki directory and the Karpathy
structure shows up in the file browser.

Three plugins that matter: Web Clipper (`obsidian.md/clipper`,
`github.com/obsidianmd/obsidian-clipper`) drops web articles into `raw/`; Dataview
(`github.com/blacksmithgu/obsidian-dataview`) queries frontmatter across entries, which
is how you get "show me every entry with type: account"; Marp (`marp.app`) turns
markdown into decks if you would rather not use chapter 9's HTML route.

The one setting to change before you start ingesting, from Karpathy's gist verbatim:

> In Obsidian Settings, Files and links, set 'Attachment folder path' to a fixed
> directory (e.g. raw/assets/). Then in Settings, Hotkeys, search for 'Download' to
> find 'Download attachments for current file' and bind it to a hotkey (e.g.
> Ctrl+Shift+D).

There is an Obsidian community plugin called LLM Wiki that comes up in these threads.
Its author and canonical name are not verified here. Search the community plugin
directory yourself before installing it.

## Notion plus iOS Shortcuts

`https://notion.so`, plus Shortcuts, which ships with iOS and macOS. The slowest and
most app-dependent path, and the only one a non-developer teammate can edit without a
command line. Request shapes are in `chapters/04-persistent-memory/api-reference.md`.

## Tolaria

`https://tolaria.md` for the app, `github.com/refactoringhq/tolaria` for the source.
Open-source desktop app built for this pattern: markdown files with frontmatter, native
relationships, a built-in Git client, local agents.

Watch the domain. `tolaria.md` is the app. `tolaria.app` is an unrelated Magic: The
Gathering tournament site. Use the `.md` one.

## Open WebUI plus MCP

`https://openwebui.com`, source at `github.com/open-webui/open-webui`. For running the
whole thing on your own infrastructure with no third-party API in the loop.

Two words, "Open WebUI", not "OpenWebUI". Everybody gets this wrong for a while.

MCP itself is documented at `modelcontextprotocol.io`. The retrieval server Karpathy's
gist points at is `qmd`, at `github.com/tobi/qmd`. Note the owner: there is a different
and unrelated project of the same name elsewhere on GitHub. The gist links this one.

No install command is printed here, deliberately. The book does not print one either.
Get it from the `qmd` README, which is the only copy that is current.

## Claude Code itself

Docs at `https://code.claude.com/docs/en/`, source at
`github.com/anthropics/claude-code`. The directory conventions are in
`claude-code-conventions.md` next to this file, and they are the ones that decide
whether your slash command is discovered or silently ignored.

The optional Frontend Design plugin is at `claude.com/plugins/frontend-design`. It
activates on its own when you ask for a frontend, and it tends to produce a design
system that looks less like everyone else's first design system.

## The two primary sources

Karpathy's gist:
`https://gist.github.com/karpathy/442a6bf555914893e9891c11519de94f`

Thariq's article, with its twenty demos:
`https://x.com/trq212/status/2052809885763747935`
`https://thariqs.github.io/html-effectiveness/`
`https://github.com/ThariqS/html-effectiveness`

Open the gallery next to chapter 9. The demos make the case faster than any prose does,
including the book's.
