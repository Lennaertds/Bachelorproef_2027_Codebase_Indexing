#!/usr/bin/env bash
# check-docs: skelet + kernbestanden voor deze docs/research-repo (AE-skelet, solo + research).
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
failed=0

need() {
  if [[ ! -e "$root/$1" ]]; then
    echo "MIST  $1"
    failed=1
  else
    echo "ok    $1"
  fi
}

echo "=== Kernbestanden ==="
need README.md
need AGENTS.md
need Makefile
need docs/INDEX.md
need docs/context/CONTEXT.md
need docs/context/assignment.md
need docs/research/RESEARCH.md
need docs/research/bronnen.md
need docs/research/wantlist.md
need docs/work/BACKLOG.md
need docs/work/specs/_template.md
need docs/work/logs/_template.md
need docs/decisions/_template.md
need docs/research/experiments/_template.md
need scripts/check-links.sh

echo
echo "=== BACKLOG-koppen ==="
for heading in '## Nu' '## Straks' '## Geparkeerd'; do
  if grep -q "^${heading}$" "$root/docs/work/BACKLOG.md"; then
    echo "ok    BACKLOG $heading"
  else
    echo "MIST  BACKLOG-kop: $heading"
    failed=1
  fi
done

echo
echo "=== Verboden / verouderde paden ==="
if [[ -d "$root/docs/specs" ]]; then
  echo "FOUT  docs/specs/ hoort niet — gebruik docs/work/specs/"
  failed=1
else
  echo "ok    geen docs/specs/ (specs onder work/)"
fi
if [[ -f "$root/docs/bronnen.md" ]]; then
  echo "FOUT  docs/bronnen.md — verhuisd naar docs/research/bronnen.md"
  failed=1
else
  echo "ok    geen docs/bronnen.md op docs-root"
fi

echo
echo "=== AGENTS.md lengte (richtlijn ≤ ~70 regels) ==="
lines="$(wc -l < "$root/AGENTS.md")"
echo "AGENTS.md: $lines regels"
if (( lines > 90 )); then
  echo "FOUT  AGENTS.md te lang ($lines > 90); verplaats detail naar docs/"
  failed=1
fi

exit "$failed"
