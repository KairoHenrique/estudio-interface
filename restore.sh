#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$ROOT"

if ! command -v node >/dev/null 2>&1 || ! command -v npx >/dev/null 2>&1; then
  echo "Instale o Node.js 18 ou mais novo antes de continuar." >&2
  exit 1
fi

while IFS= read -r source; do
  [[ -n "$source" ]] || continue
  echo "INSTALL ${source}"
  npx --yes skills add "$source" -g -a cursor -y --skill '*' --copy
done < <(node -e "const c=require('./catalog.json'); for (const s of c.sources) console.log(s.source)")

cursor_skills="${HOME}/.cursor/skills"
agents_skills="${HOME}/.agents/skills"
mkdir -p "$cursor_skills"

if [[ -d "$agents_skills" ]]; then
  for dir in "$agents_skills"/*; do
    [[ -d "$dir" ]] || continue
    name="$(basename "$dir")"
    link="${cursor_skills}/${name}"
    if [[ ! -e "$link" && ! -L "$link" ]]; then
      ln -s "$dir" "$link"
      echo "LINK ${name}"
    fi
  done
fi

studio_destination="${cursor_skills}/ui-studio"
if [[ -L "$studio_destination" ]]; then
  rm "$studio_destination"
elif [[ -d "$studio_destination" ]]; then
  rm -rf "$studio_destination"
fi

cp -R "${ROOT}/skills/ui-studio" "$studio_destination"
echo "COPIED ui-studio"
echo "Pronto. Abra um chat novo no Cursor para a lista de skills aparecer."
