#!/usr/bin/env bash
# Create a new post or journal entry from a template.
#   ./new.sh post "Does mixture ranking transfer across scale?"
#   ./new.sh journal "pilot noise floor"
set -euo pipefail

kind="${1:-}"
title="${2:-}"
if [[ "$kind" != "post" && "$kind" != "journal" ]] || [[ -z "$title" ]]; then
  echo "usage: ./new.sh post|journal \"Title\"" >&2
  exit 1
fi

date="$(date +%Y-%m-%d)"
slug="$(echo "$title" | tr '[:upper:]' '[:lower:]' | sed -E 's/[^a-z0-9]+/-/g; s/^-+|-+$//g')"

if [[ "$kind" == "post" ]]; then
  path="posts/${slug}.qmd"
else
  path="journal/${date}-${slug}.qmd"
fi

if [[ -e "$path" ]]; then
  echo "already exists: $path" >&2
  exit 1
fi

# Escape characters that are special in sed replacements
safe_title="$(printf '%s' "$title" | sed -e 's/[\/&|]/\\&/g' -e 's/"/\\\\"/g')"
sed -e "s|TITLE|${safe_title}|" -e "s|DATE|${date}|" "_templates/${kind}.qmd" > "$path"
echo "created $path"
