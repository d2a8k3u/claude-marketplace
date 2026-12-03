#!/usr/bin/env bash
set -euo pipefail

readonly marketplace=.claude-plugin/marketplace.json
readonly manifest_path=.claude-plugin/plugin.json

error_log=$(mktemp)
trap 'rm -f "$error_log"' EXIT
status=0

report() {
  echo "::error::$1"
  status=1
}

while read -r name repo; do
  if ! manifest=$(gh api -H "Accept: application/vnd.github.raw+json" "repos/$repo/contents/$manifest_path" 2>"$error_log"); then
    report "$name: cannot read $manifest_path from github.com/$repo: $(<"$error_log")"
    continue
  fi
  if ! manifest_name=$(jq -r '.name // empty' <<<"$manifest"); then
    report "$name: $manifest_path of github.com/$repo is not a valid plugin manifest"
    continue
  fi
  if [ "$manifest_name" != "$name" ]; then
    report "$name: $manifest_path of github.com/$repo is named \"$manifest_name\""
  fi
done < <(jq -r '.plugins[] | select(.source | type == "object") | "\(.name) \(.source | .repo // (.url // "" | ltrimstr("https://github.com/") | rtrimstr(".git")))"' "$marketplace")

exit "$status"
