#!/usr/bin/env bash
# check-links: meldt relatieve links in Markdown-bestanden die naar een niet-bestaand bestand wijzen.
# Gebruik: scripts/check-links.sh [map] [--exclude submap ...] [--ignore-link linkprefix ...]
# Een uitgesloten submap wordt overgeslagen en met naam gemeld, zodat de uitzondering zichtbaar is.
# Een genegeerd linkprefix (--ignore-link) onderdrukt de melding voor links die met dat pad beginnen.
# Slaat over: externe links, ankers, codeblokken, inline code, HTML-commentaar, <placeholders>
# en het tijdelijke opstartpakket _bootstrap/.
set -euo pipefail

root="${1:-.}"
root="${root%/}"
(($#)) && shift
prune=(-path "$root/.git" -o -path '*/node_modules' -o -path "$root/tmp" -o -path "$root/_bootstrap")
ignore_links=()
args_left=()
while (($#)); do
  case "$1" in
    --exclude)
      shift
      excluded="${1%/}"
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
      shift
      ;;
    --ignore-link)
      shift
      ignore_links+=("$1")
      shift
      ;;
    *)
      args_left+=("$1")
      shift
      ;;
  esac
done
set -- "${args_left[@]}"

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
    # Sla links over die een genegeerd pad bevatten (vb. elke link naar Agent_Engineering/)
    skip=false
    for ignored in "${ignore_links[@]}"; do
      if [[ "$target" == *"$ignored"* ]]; then
        skip=true
        break
      fi
    done
    $skip && continue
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
