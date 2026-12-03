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

while read -r entry; do
  name=$(jq -r '.name' <<<"$entry")
  repo=$(jq -r '.source | .repo // (.url // "" | ltrimstr("https://github.com/") | rtrimstr(".git"))' <<<"$entry")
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
  if ! jq -e --argjson entry "$entry" '.description == $entry.description' >/dev/null <<<"$manifest"; then
    report "$name: the description differs from the one in $manifest_path of github.com/$repo"
  fi
done < <(jq -c '.plugins[] | select(.source | type == "object")' "$marketplace")

exit "$status"
