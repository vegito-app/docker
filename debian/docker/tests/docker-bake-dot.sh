#!/usr/bin/env bash
set -euo pipefail

renderer="$(dirname "$0")/../bin/docker-bake-dot"
plan=$(mktemp)
trap 'rm -f "$plan"' EXIT
cat > "$plan" <<'JSON'
{"target":{
  "app-version-ci":{"context":".","contexts":{"base":"docker-image://registry:5000/base:v1","tool":"target:tool","src":"./src"}},
  "app-latest-ci":{"context":".","contexts":{"base":"docker-image://registry:5000/base:v1","tool":"target:tool","src":"./src"}},
  "tool":{"context":"tools","contexts":{"base":"docker-image://registry:5000/base:v1"}}
}}
JSON
small=$("$renderer" small "$plan")
large=$("$renderer" large "$plan")
[[ $(grep -c ' -> ' <<< "$small") == 3 ]]
[[ $(grep -c ' -> ' <<< "$large") == 5 ]]
[[ $(grep -Fc '"image:registry:5000/base:v1" [label=' <<< "$small") == 1 ]]
grep -Fq '"tool" -> "app";' <<< "$small"
grep -Fq '"image:registry:5000/base:v1" -> "app";' <<< "$small"
