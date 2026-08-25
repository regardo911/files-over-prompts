#!/bin/sh
# scaffolds a wiki vault: two folders, a schema file, the prompt templates, the two
# slash commands. nothing here is clever. it is a guarded cp, and the guard is the
# whole point: point it at a directory you already keep notes in and it must not eat
# anything.
#
#   ./install.sh                    -> ~/wiki
#   ./install.sh ~/notes/ai         -> anywhere you like
#   ./install.sh --dry-run <path>   -> says what it would do, touches nothing
#   ./install.sh --force <path>     -> overwrites files that are already there
set -eu

DRY=0
FORCE=0
VAULT=""

for arg in "$@"; do
  case "$arg" in
    --dry-run) DRY=1 ;;
    --force)   FORCE=1 ;;
    -h|--help) sed -n '2,10p' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
    -*)        echo "install.sh: unknown option $arg" >&2; exit 2 ;;
    *)
      if [ -n "$VAULT" ]; then
        echo "install.sh: one path please, got two" >&2
        exit 2
      fi
      VAULT="$arg"
      ;;
  esac
done

[ -n "$VAULT" ] || VAULT="$HOME/wiki"
case "$VAULT" in
  "~") VAULT="$HOME" ;;
  "~/"*) VAULT="$HOME/${VAULT#\~/}" ;;
esac

REPO=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)

WROTE=0
KEPT=0
SCHEMA_IS_NEW=0

note() { printf '  %-18s %s\n' "$1" "$2"; }

mkdirp() {
  if [ -d "$1" ]; then
    return 0
  fi
  if [ "$DRY" -eq 1 ]; then
    note "would create dir" "$1"
  else
    mkdir -p "$1"
    note "created dir" "$1"
  fi
}

# src is relative to the repo, dest absolute. a file that is already there is left
# alone unless --force, because the reader's copy is worth more than ours.
place() {
  src="$REPO/$1"
  dest="$2"
  if [ ! -f "$src" ]; then
    note "MISSING in repo" "$1"
    return 1
  fi
  if [ -f "$dest" ] && [ "$FORCE" -eq 0 ]; then
    KEPT=$((KEPT + 1))
    note "kept yours" "$dest"
    return 0
  fi
  if [ -f "$dest" ]; then
    now="overwrite"; past="overwrote"
  else
    now="write"; past="wrote"
  fi
  if [ "$DRY" -eq 1 ]; then
    note "would $now" "$dest"
  else
    cp "$src" "$dest"
    note "$past" "$dest"
    if [ "$dest" = "$VAULT/CLAUDE.md" ]; then
      SCHEMA_IS_NEW=1
    fi
  fi
  WROTE=$((WROTE + 1))
}

echo
if [ "$DRY" -eq 1 ]; then
  echo "dry run. nothing below actually happens."
fi
echo "vault: $VAULT"
echo

mkdirp "$VAULT"
mkdirp "$VAULT/raw"
mkdirp "$VAULT/wiki"
mkdirp "$VAULT/source"
mkdirp "$VAULT/.claude/commands"

place wiki-skeleton/CLAUDE.md                       "$VAULT/CLAUDE.md"
place chapters/04-persistent-memory/memory-pack.md  "$VAULT/memory-pack.md"

for f in yang-kremb-show-notes.md discovery-acme-q3.md tickets-login-failures-bundle.md \
         pr-12345-streaming-fix.md abstract-arxiv-2410-12345.md; do
  place "wiki-skeleton/raw/$f" "$VAULT/raw/$f"
done

# the thirteen templates the book tells you to keep in source/, at its own filenames
for f in \
  chapters/03-first-llm-wiki/wiki-ingest.md \
  chapters/06-design-system/design-system-prompt.md \
  chapters/07-plans-reports-explainers/implementation-plan-prompt.md \
  chapters/07-plans-reports-explainers/status-report-prompt.md \
  chapters/07-plans-reports-explainers/explainer-prompt.md \
  chapters/08-code-review/pr-review-prompt.md \
  chapters/08-code-review/code-tour-prompt.md \
  chapters/09-design-artifacts/component-variants-prompt.md \
  chapters/09-design-artifacts/svg-illustration-prompt.md \
  chapters/10-throwaway-editors/triage-template.md \
  chapters/10-throwaway-editors/editor-template.md \
  chapters/11-team-scale/verification-prompt.md \
  chapters/12-maintenance/maintenance-routine.md ; do
  place "$f" "$VAULT/source/$(basename "$f")"
done

# slash commands are only discovered under .claude/commands. maintenance-routine goes
# to both places on purpose: source/ is your copy of the template, this is the copy
# that makes /maintenance-routine a thing you can type.
place chapters/05-lint-and-retrieval/wiki-lint.md    "$VAULT/.claude/commands/wiki-lint.md"
place chapters/12-maintenance/maintenance-routine.md "$VAULT/.claude/commands/maintenance-routine.md"

# the chapter 4 import is appended only to a schema file this run just wrote. an
# existing CLAUDE.md is somebody's work and does not get edited by a script.
SECTION="$REPO/chapters/04-persistent-memory/claude-md-memory-pack.md"
echo
if [ "$DRY" -eq 1 ]; then
  echo "  a fresh CLAUDE.md would also get the chapter 4 Memory Pack section appended."
elif [ "$SCHEMA_IS_NEW" -eq 1 ]; then
  printf '\n' >> "$VAULT/CLAUDE.md"
  tail -n +3 "$SECTION" >> "$VAULT/CLAUDE.md"
  note "appended" "Memory Pack section (chapter 4) to $VAULT/CLAUDE.md"
else
  echo "  your CLAUDE.md was left alone. to wire chapter 4's memory pack, append the"
  echo "  eight lines in chapters/04-persistent-memory/claude-md-memory-pack.md to it."
fi

echo
echo "  files written: $WROTE    left alone: $KEPT"
if [ "$KEPT" -gt 0 ] && [ "$FORCE" -eq 0 ]; then
  echo "  --force overwrites those. it does not ask twice."
fi

if [ "$VAULT" != "$HOME/wiki" ]; then
  echo
  echo "  heads up: the templates carry the book's ~/wiki paths word for word, on purpose."
  echo "  swap them for $VAULT when you run one, or symlink ~/wiki here."
fi

echo
echo "  next: fill in $VAULT/memory-pack.md, then open Claude Code in $VAULT and ask it:"
echo "  who am I and what are we working on?"
echo
