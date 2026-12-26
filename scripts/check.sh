#!/usr/bin/env bash
# Book integrity check: render the Quarto book and run static checks.
# Usage: conda activate ai-safety-security && scripts/check.sh
# Exit codes: 0 all checks passed, 1 a check failed, 2 environment/setup problem.
set -uo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
BOOK="$ROOT/book"
SITE="$BOOK/_site"
LOG="$(mktemp)" || { echo "cannot create temp file" >&2; exit 2; }
trap 'rm -f "$LOG"' EXIT

# Known-benign render log lines; extend here, one pattern per entry, with the reason.
BENIGN=(
  "tinytex"                     # HTML-only build, no LaTeX needed
  "no TeX installation"         # same
  "Kernel is running over TCP"  # jupyter_client >= 8.7 notice on CI runners, not a render problem
)

die() { echo "   SETUP ERROR: $*" >&2; exit 2; }

for cmd in quarto grep find; do
  command -v "$cmd" >/dev/null 2>&1 || die "'$cmd' not on PATH (activate the ai-safety-security env)"
done
[ -f "$BOOK/_quarto.yml" ] || die "no book/_quarto.yml under $ROOT"

fail=0

echo "==> quarto render"
if ! quarto render "$BOOK" --to html >"$LOG" 2>&1; then
  echo "   render FAILED"; tail -30 "$LOG"; exit 1
fi

[ -d "$SITE" ] || die "render succeeded but $SITE is missing"
html_count=$(find "$SITE" -name '*.html' | wc -l | tr -d ' ')
[ "$html_count" -gt 0 ] || die "no HTML in $SITE; checks below would pass vacuously"

benign_re=$(IFS='|'; echo "${BENIGN[*]}")

echo "==> render warnings/errors"
if grep -iE "WARN|ERROR" "$LOG" | grep -viE "$benign_re"; then
  echo "   ^ warnings present"; fail=1
fi

echo "==> unresolved citations"
if grep -rEoh "\[@[A-Za-z0-9_:-]+\]" "$SITE" --include='*.html' | sort -u | grep .; then
  echo "   ^ unresolved citations"; fail=1
fi

echo "==> unresolved cross-references"
if grep -rEoh "\?@[A-Za-z0-9_:-]+" "$SITE" --include='*.html' | sort -u | grep .; then
  echo "   ^ unresolved cross-references"; fail=1
fi

echo "==> stylesheet bundled"
[ -f "$SITE/assets/styles.css" ] || { echo "   ^ styles.css not bundled"; fail=1; }

echo "==> executable code cells (no errors)"
if grep -rlE "cell-output-error|Traceback \(most recent call last\)" "$SITE" --include='*.html' | grep .; then
  echo "   ^ code cell errors"; fail=1
fi

if [ "$fail" -eq 0 ]; then echo "ALL CHECKS PASSED ($html_count pages)"; else echo "CHECKS FAILED"; exit 1; fi
