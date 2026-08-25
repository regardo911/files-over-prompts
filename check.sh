#!/bin/sh
# integrity check for this repo, not for your wiki. it never reads your vault and it
# never runs an agent. offline, no key, no network.
#
#   ./check.sh            -> checks the repo it lives in
#   ./check.sh <path>     -> checks a copy somewhere else
set -u

ROOT="${1:-$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)}"
cd "$ROOT" || { echo "check.sh: no such directory: $ROOT" >&2; exit 2; }

FAIL=0
CHECKED=0
bad() { printf '  FAIL  %s\n' "$1"; FAIL=1; }
ok()  { printf '  ok    %s\n' "$1"; }

PIN='Pin: ~/wiki/design-system.html'

echo
echo "checking $ROOT"

# ---------------------------------------------------------- 1. the copy table
# the table is the fastest path for anyone who finished the book. a row pointing at
# a path that moved is the worst single failure this repo can have.
echo
echo "1. every path named in the README copy table"
# column 3 only. column 4 is where things land in the reader's vault, and demanding
# that source/ and .claude/commands/ exist in here is how the first version of this
# check failed on a repo that was fine.
MISSING=""
TABLE=$(awk '/^\| Ch \| Copy this/,/^$/' README.md)
for p in $(printf '%s\n' "$TABLE" | awk -F'|' '/^\| [0-9]/ { print $3 }' | grep -o '`[a-zA-Z0-9._/-]*`' | tr -d '`'); do
  CHECKED=$((CHECKED + 1))
  [ -e "$p" ] || MISSING="$MISSING $p"
done
if [ -n "$MISSING" ]; then bad "copy table names paths that are not here:$MISSING"
else ok "$CHECKED paths, all present"; fi

# ------------------------------------------------------- 2. internal md links
echo
echo "2. internal markdown links"
BROKEN=""
N=0
for f in $(find . -name '*.md' -not -path './.git/*'); do
  d=$(dirname "$f")
  for target in $(grep -o '](\.\{0,2\}[a-zA-Z0-9._/-]*)' "$f" | sed 's/^](//; s/)$//'); do
    case "$target" in \#*|http*|mailto:*) continue ;; esac
    N=$((N + 1))
    [ -e "$d/$target" ] || BROKEN="$BROKEN $f->$target"
  done
done
CHECKED=$((CHECKED + N))
if [ -n "$BROKEN" ]; then bad "broken:$BROKEN"; else ok "$N links resolve"; fi

# ------------------------------------------------------------- 3. the pin line
# every downstream prompt opens with it. one prompt with a stale path is how a
# reader ends up with four artifacts that do not look like a set.
echo
echo "3. the pin line"
STRAY=$(grep -rh '^Pin:' --include='*.md' . | grep -vc "^$PIN" || true)
TOTAL=$(grep -rh '^Pin:' --include='*.md' . | wc -l | tr -d ' ')
CHECKED=$((CHECKED + TOTAL))
if [ "$STRAY" -ne 0 ]; then
  bad "$STRAY of $TOTAL pin lines do not point at ~/wiki/design-system.html"
  grep -rn '^Pin:' --include='*.md' . | grep -v "$PIN"
else
  ok "$TOTAL pin lines, all pointing at the same file"
fi

# --------------------------------------------------- 4. slots left unfilled in prose
# the templates have deliberate slots and are not scanned here. this looks only at
# the pages this repo wrote about itself: the READMEs, the reference pages, GOTCHAS.
echo
echo "4. unfilled slots in our own prose"
OURS="README.md GOTCHAS.md $(ls reference/*.md 2>/dev/null) $(ls chapters/*/README.md 2>/dev/null)"
HITS=$(grep -nE '<[A-Z][A-Z_0-9 ]*>|TODO|TKTK|FIXME|XXX' $OURS 2>/dev/null || true)
CHECKED=$((CHECKED + $(echo "$OURS" | wc -w | tr -d ' ')))
if [ -n "$HITS" ]; then bad "left in:"; echo "$HITS"; else ok "none"; fi

# ------------------------------------------------- 5. the five fixtures and entries
# a reader who followed chapter 3 must find the same five filenames here that the
# chapter told them to create. a rename here is a rename of the book.
echo
echo "5. the five chapter 3 filenames"
RAWS="yang-kremb-show-notes.md discovery-acme-q3.md tickets-login-failures-bundle.md pr-12345-streaming-fix.md abstract-arxiv-2410-12345.md"
ENTRIES="concept-personal-ai-os.md account-acme.md issue-login-failures-safari.md module-streaming.md concept-chunking-with-overlap.md"
MISS=""
for f in $RAWS; do
  CHECKED=$((CHECKED + 1))
  [ -f "wiki-skeleton/raw/$f" ] || MISS="$MISS raw/$f"
done
for e in $ENTRIES; do
  CHECKED=$((CHECKED + 1))
  grep -q "$e" chapters/03-first-llm-wiki/README.md || MISS="$MISS entry:$e"
done
if [ -n "$MISS" ]; then bad "missing:$MISS"; else ok "five raw sources, five entry names"; fi

# ------------------------------------------- 6. the book-verbatim files, unchanged
# these files are printed whole in the book and were transcribed out of it by line
# range. a hash is the only way, offline, to prove nobody has quietly improved one.
echo
echo "6. book-verbatim artifacts"
if command -v sha256sum > /dev/null 2>&1; then HASH="sha256sum"
elif command -v shasum > /dev/null 2>&1; then HASH="shasum -a 256"
else
  bad "no sha256sum and no shasum, cannot verify the templates"
  HASH=""
fi
if [ -n "$HASH" ]; then
  DRIFT=""
  N=0
  while read -r want path; do
    [ -z "$want" ] && continue
    N=$((N + 1))
    got=$($HASH "$path" 2>/dev/null | cut -d' ' -f1)
    [ "$got" = "$want" ] || DRIFT="$DRIFT $path"
  done <<'MANIFEST'
177473debb37392e4cf71851431f02f8714c8ec0d17b82f8edbdb06c446c8b67 chapters/03-first-llm-wiki/wiki-ingest.md
d21222b6488847268ccd90bbb359c8844f3e2ba2be5d0c34af9f7f4058d6cd3e wiki-skeleton/CLAUDE.md
90a29e2a4691d66b394cf96cd3106c037b719c14d57405e956b04aebe944474a chapters/04-persistent-memory/claude-md-memory-pack.md
1adf30276abcdfe19eba94f0f7481c78b02edd09acf95d0dd65266e80dcd4c80 chapters/04-persistent-memory/memory-pack.md
a00afee5c8020f05a2d31b7cbc5a87538b916a601d999c4491da35f469b82879 chapters/04-persistent-memory/mcp.json.example
c160993db428448b40bfbe862888f21a3267d21556b83b96e851264f42ea8004 chapters/05-lint-and-retrieval/wiki-lint.md
7f19a31a6939d1152ed6fbb16d73e0a435d68e2e5e3054dbd102cddd61b31740 chapters/06-design-system/design-system-prompt.md
156237428c8ec01c4dbbaa3cded89db999e6b6d8e1d1b6b47e23015343f673d9 chapters/07-plans-reports-explainers/implementation-plan-prompt.md
976b09e6d59e7c87fc3cd050879435097e652722be5dea85865cc0105993b91f chapters/07-plans-reports-explainers/status-report-prompt.md
c29f958d5a2491885cabbccb917ecdad35073ce8301d1088893606f8950b2412 chapters/07-plans-reports-explainers/explainer-prompt.md
f4c7c6a9129e7cddf35b125fd12afb72945e5a8bd178451b4447485a2672002c chapters/08-code-review/pr-review-prompt.md
f7063c9e2273d312e445cd3d1bdd2ac744e1bc4baed15ebb2556d9ee4318fb09 chapters/08-code-review/code-tour-prompt.md
8b3fd07cffdd54f710b7f296002ded5a782a306c1c8c453033a73f8f508aee04 chapters/09-design-artifacts/component-variants-prompt.md
cc14c476fa7634208c34c50c27a80d44da09041bb27ebea6b51de81b1dff0d17 chapters/09-design-artifacts/svg-illustration-prompt.md
e605f6aada3eed13a5c56edcf2f418bb6072d23f593a2a8095e3748e6a019d53 chapters/09-design-artifacts/slide-deck-prompt.md
49fe833842fd626c997a22200d08e5934afbf35b9dddea024544a2824f3b5ee6 chapters/10-throwaway-editors/triage-template.md
f57fe16cb1623879176a2bfe596029ac679f92b35cf02983433f09320dbddedc chapters/10-throwaway-editors/feature-flag-editor-prompt.md
692d11af6d6982cd99326eb6c4fc721dc3da8d227f4431e3a00285316d2596af chapters/10-throwaway-editors/prompt-tuner-prompt.md
f79885901edbdd95120cfaf6703ac45d6fd2f57f65edcb12b61626435b15dd08 chapters/10-throwaway-editors/editor-template.md
304a42c237ef351fe5eda3463dc9bddf64be40d4a23bb85e99b977e3dc7f737c chapters/11-team-scale/brainstorm-prompt.md
a9068d2c1cd6843aa4d7cd1f8245be59abb45b98eaae4bcc7947cce37b2b7b59 chapters/11-team-scale/verification-prompt.md
94d1c3b7c82ad617fea7201f7c705e1519f990e455beef31f5ee95936001e67f chapters/12-maintenance/maintenance-routine.md
MANIFEST
  CHECKED=$((CHECKED + N))
  if [ -n "$DRIFT" ]; then bad "no longer match the book:$DRIFT"; else ok "$N artifacts match the book, byte for byte"; fi
fi

# ------------------------------------------------------------------- the count
echo
if [ "$CHECKED" -eq 0 ]; then
  echo "FAIL: checked nothing. a validator that matches zero files and exits 0 is worse"
  echo "than no validator, so this is an error."
  exit 1
fi
echo "checked $CHECKED things."
if [ "$FAIL" -eq 0 ]; then echo "PASS"; else echo "FAIL"; fi
exit $FAIL
