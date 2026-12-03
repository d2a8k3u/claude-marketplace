#!/usr/bin/env bash
set -e

status=0
while read -r name repo; do
  manifest_name=$(gh api -H "Accept: application/vnd.github.raw+json" "repos/$repo/contents/.claude-plugin/plugin.json" 2>/dev/null | jq -r '.name // empty' 2>/dev/null) || true
  if [ "$manifest_name" != "$name" ]; then
    echo "::error::$name: github.com/$repo has no public .claude-plugin/plugin.json named \"$name\" on its default branch"
    status=1
  fi
done < <(jq -r '.plugins[] | select(.source | type == "object") | "\(.name) \(.source | .repo // (.url // "" | ltrimstr("https://github.com/") | rtrimstr(".git")))"' .claude-plugin/marketplace.json)
exit "$status"
