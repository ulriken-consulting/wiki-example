#!/usr/bin/env bash
#
# Links this wiki's .agents/skills folder into a product repo via a symlink, so Codex
# discovers the shared skills without copying files.
#
# Run this script FROM INSIDE the product repo that should gain access to the skills
# (e.g. my-frontend/). It creates a symlink at <product-repo>/.agents/skills pointing at
# this wiki's .agents/skills folder, assuming the sibling-clone layout described in
# docs/workspace-setup.md:
#
#     ~/dev/wiki-example/   (this wiki)
#     ~/dev/my-frontend/       (product repo — run the script from here)
#
# Defaults to a dry run; pass --apply to actually create the symlink.
#
# Usage:
#   ../wiki-example/scripts/link-skills.sh [--wiki-path <path>] [--apply]

set -euo pipefail

wiki_path="../wiki-example"
apply=false

while [[ $# -gt 0 ]]; do
  case "$1" in
    --wiki-path)
      wiki_path="$2"
      shift 2
      ;;
    --apply)
      apply=true
      shift
      ;;
    *)
      echo "Unknown argument: $1" >&2
      exit 1
      ;;
  esac
done

if [[ ! -d "$wiki_path" ]]; then
  echo "Could not find wiki repo at '$wiki_path'. Run this from inside the product repo, and pass --wiki-path if your wiki repo isn't at the default relative location." >&2
  exit 1
fi

resolved_wiki_path="$(cd "$wiki_path" && pwd)"
source_skills_path="$resolved_wiki_path/.agents/skills"

if [[ ! -d "$source_skills_path" ]]; then
  echo "No .agents/skills folder found at '$source_skills_path'. Check --wiki-path points at the wiki repo root." >&2
  exit 1
fi

target_agents_path="$(pwd)/.agents"
target_link_path="$target_agents_path/skills"

if [[ -e "$target_link_path" || -L "$target_link_path" ]]; then
  if [[ -L "$target_link_path" ]]; then
    echo "A symlink already exists at '$target_link_path' -> '$(readlink "$target_link_path")'."
    echo "Remove it first (rm '$target_link_path') if you want to re-point it."
  else
    echo "'$target_link_path' already exists and is not a symlink. Refusing to overwrite a real folder/file — move or remove it manually first." >&2
  fi
  exit 1
fi

echo "Source (this wiki's skills):   $source_skills_path"
echo "Target (new symlink):          $target_link_path"

if [[ "$apply" != true ]]; then
  echo ""
  echo "Dry run only — no changes made. Re-run with --apply to create the symlink."
  exit 0
fi

mkdir -p "$target_agents_path"
ln -s "$source_skills_path" "$target_link_path"
echo "Created symlink: $target_link_path -> $source_skills_path"
echo ""
echo "Consider adding '.agents/skills' to this repo's .gitignore if you don't want the"
echo "symlink itself tracked (each clone should run this script locally instead)."
