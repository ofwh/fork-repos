#!/usr/bin/env sh
set -eu

local_branches=$(git branch --format='%(refname:strip=2)')

while IFS= read -r full_branch_name; do
    case "$full_branch_name" in
        */*) ;;
        *) continue ;;
    esac

    repo="${full_branch_name%%/*}"
    branch_name="${full_branch_name#*/}"

    printf 'Syncing %s from %s/%s\n' "$full_branch_name" "$repo" "$branch_name"
    git switch "$full_branch_name"
    git pull "$repo" "$branch_name"
    git push
done <<EOF
$local_branches
EOF

git switch main
