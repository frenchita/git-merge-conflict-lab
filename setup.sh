#!/usr/bin/env bash
set -euo pipefail

mkdir lab
git init --initial-branch=main lab
cd lab

git config --local user.name 'Merge Lab'
git config --local user.email 'merge-lab@example.invalid'
git config --local commit.gpgSign false
git config --local rerere.enabled false
git config --local merge.conflictStyle merge
git config --local core.autocrlf false

printf '%s\n' 'FEATURE_FLAGS=search' > settings.env
git add -- settings.env
git commit -m 'Enable search'

git switch -c topic
printf '%s\n' 'FEATURE_FLAGS=search,audit' > settings.env
git add -- settings.env
git commit -m 'Enable audit'

git switch main
printf '%s\n' 'FEATURE_FLAGS=search,export' > settings.env
git add -- settings.env
git commit -m 'Enable export'
