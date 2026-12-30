#!/usr/bin/env bash
# Assigns each user story to its sprint (Iteration field) in the GitHub Project.
# Usage: ./scripts/set-sprints.sh
set -euo pipefail

OWNER="GabymorV"
PROJECT_NUMBER=1

# Pairs "issue number:sprint number"
SPRINTS="1:0 2:1 9:1 3:2 5:2 6:2 4:3 7:3 8:3 10:3 11:3"

PROJECT_ID=$(gh project view "$PROJECT_NUMBER" --owner "$OWNER" --format json --jq '.id')
QUERY='query($id: ID!) { node(id: $id) { ... on ProjectV2 { field(name: "Sprint") {
  ... on ProjectV2IterationField { id configuration { iterations { id title } } } } } } }'

# Fetch everything once, before the loop
FIELD_ID=$(gh api graphql -f query="$QUERY" -f id="$PROJECT_ID" --jq '.data.node.field.id')
ITERATIONS=$(gh api graphql -f query="$QUERY" -f id="$PROJECT_ID" \
  --jq '.data.node.field.configuration.iterations[] | "\(.title)=\(.id)"')
ITEMS=$(gh project item-list "$PROJECT_NUMBER" --owner "$OWNER" --limit 100 --format json \
  --jq '.items[] | "\(.content.number)=\(.id)"')

for pair in $SPRINTS; do
  num=${pair%%:*}
  sprint=${pair##*:}
  iter=$(echo "$ITERATIONS" | grep "^Sprint $sprint=" | cut -d= -f2)
  item=$(echo "$ITEMS" | grep "^$num=" | cut -d= -f2)
  gh project item-edit --project-id "$PROJECT_ID" --id "$item" --field-id "$FIELD_ID" --iteration-id "$iter"
done
