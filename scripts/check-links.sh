#!/usr/bin/env bash
# check-links: meldt relatieve links in Markdown-bestanden die naar een niet-bestaand bestand wijzen.
# Gebruik: scripts/check-links.sh [map] [--exclude submap ...]
# Een uitgesloten submap wordt overgeslagen en met naam gemeld, zodat de uitzondering zichtbaar is.
# Slaat over: externe links, ankers, codeblokken, inline code, HTML-commentaar, <placeholders>
# en het tijdelijke opstartpakket _bootstrap/.
set -euo pipefail

root="${1:-.}"
root="${root%/}"
(($#)) && shift
prune=(-path "$root/.git" -o -path '*/node_modules' -o -path "$root/tmp" -o -path "$root/_bootstrap")
for excluded in "$@"; do
  [[ "$excluded" == "--exclude" ]] && continue
  excluded="${excluded%/}"
  # Een kapotte symlink telt ook als uitgesloten: `find -path` bereikt hem anders niet.
  if [[ -e "$root/$excluded" || -L "$root/$excluded" ]]; then
    if [[ -L "$root/$excluded" && ! -e "$root/$excluded" ]]; then
      echo "overgeslagen: $root/$excluded (uitgesloten; symlink naar een ontbrekend doel)"
    else
      echo "overgeslagen: $root/$excluded (uitgesloten)"
    fi
    prune+=(-o -path "$root/$excluded")
  else
    echo "overgeslagen: $root/$excluded (uitgesloten, bestaat niet)"
  fi
done

link_targets() {
  awk '
    /^[ \t]*<!--/ && !/-->/ { comment = 1; next }
    comment { if (/-->/) comment = 0; next }
    match($0, /^[ \t]*(```+|~~~+)/) {
      marker = substr($0, RSTART, RLENGTH); gsub(/[ \t]/, "", marker)
      if (fence == "") { fence = marker; next }
      if ($0 ~ /^[ \t]*[`~]+[ \t]*$/ && substr(marker, 1, 1) == substr(fence, 1, 1) && length(marker) >= length(fence)) fence = ""
      next
    }
    fence != "" { next }
    { gsub(/`[^`]*`/, ""); print }
  ' "$1" | grep -oE '\]\([^)[:space:]]+\)' | sed -E 's/^\]\(//; s/\)$//' || true
}

failed=0
while IFS= read -r -d '' file; do
  dir="$(dirname "$file")"
  while IFS= read -r link; do
    target="${link%%#*}"
    if [[ -z "$target" || "$target" =~ ^[a-zA-Z][a-zA-Z0-9+.-]*: || "$target" == *"<"* || "$target" == *"{{"* ]]; then
      continue
    fi
    if [[ "$target" == /* ]]; then path="$root$target"; else path="$dir/$target"; fi
    path="${path//%20/ }"
    if [[ ! -e "$path" ]]; then
      echo "$file: dode link naar $link"
      failed=1
    fi
  done < <(link_targets "$file")
done < <(find "$root" \( "${prune[@]}" \) -prune -o -name '*.md' -type f -print0)

if ((failed)); then
  echo "Dode links gevonden." >&2
fi
exit "$failed"
