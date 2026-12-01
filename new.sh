#!/usr/bin/env bash
# Create a new post or journal entry from a template.
#   ./new.sh post "Does mixture ranking transfer across scale?"
#   ./new.sh journal "pilot noise floor"
# Add --tex to write it in LaTeX instead of Markdown:
#   ./new.sh post "Does mixture ranking transfer across scale?" --tex
set -euo pipefail

ext="qmd"
args=()
for a in "$@"; do
  if [[ "$a" == "--tex" ]]; then ext="tex"; else args+=("$a"); fi
done

kind="${args[0]:-}"
title="${args[1]:-}"
if [[ "$kind" != "post" && "$kind" != "journal" ]] || [[ -z "$title" ]]; then
  echo "usage: ./new.sh post|journal \"Title\" [--tex]" >&2
  exit 1
fi

date="$(date +%Y-%m-%d)"
slug="$(echo "$title" | tr '[:upper:]' '[:lower:]' | sed -E 's/[^a-z0-9]+/-/g; s/^-+|-+$//g')"

if [[ "$kind" == "post" ]]; then
  base="posts/${slug}"
else
  base="journal/${date}-${slug}"
fi
path="${base}.${ext}"

# A .tex and a .qmd with the same name would produce the same page.
for existing in "${base}.qmd" "${base}.tex"; do
  if [[ -e "$existing" ]]; then
    echo "already exists: $existing" >&2
    exit 1
  fi
done

# Escape characters that are special in sed replacements
safe_title="$(printf '%s' "$title" | sed -e 's/[\/&|]/\\&/g' -e 's/"/\\\\"/g')"
sed -e "s|TITLE|${safe_title}|" -e "s|DATE|${date}|" "_templates/${kind}.${ext}" > "$path"
echo "created $path"
