#!/usr/bin/env bash
set -euo pipefail

if ! git rev-parse -q --verify MERGE_HEAD >/dev/null; then
  printf '%s\n' 'No merge in progress.' >&2
  exit 1
fi

unmerged=$(git ls-files -u)
if [[ -n "$unmerged" ]]; then
  printf '%s\n' 'Unmerged entries remain.' >&2
  exit 1
fi

git diff --cached --check
if ! diff -u ../.env.example <(git show :settings.env); then
  printf '%s\n' 'Staged settings.env does not match .env.example.' >&2
  exit 1
fi

if ! git diff --exit-code -- settings.env; then
  printf '%s\n' 'settings.env has unstaged changes.' >&2
  exit 1
fi

printf '%s\n' 'Ready to commit.'
