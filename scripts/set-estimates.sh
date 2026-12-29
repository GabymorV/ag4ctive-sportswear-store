#!/usr/bin/env bash
# Sets Story Points (Estimate field) for each user story in the GitHub Project.
# Usage: ./scripts/set-estimates.sh
set -euo pipefail

OWNER="GabymorV"
PROJECT_NUMBER=1

# Pairs "issue number:story points"
ESTIMATES="1:3 2:8 3:8 4:3 5:3 6:2 7:3 8:3 9:3 10:2 11:2"

PROJECT_ID=$(gh project view "$PROJECT_NUMBER" --owner "$OWNER" --format json --jq '.id')
FIELD_ID=$(gh project field-list "$PROJECT_NUMBER" --owner "$OWNER" --format json \
  --jq '.fields[] | select(.name == "Estimate") | .id')

for pair in $ESTIMATES; do
  num=${pair%%:*}
  pts=${pair##*:}
  item=$(gh project item-list "$PROJECT_NUMBER" --owner "$OWNER" --format json \
    --jq ".items[] | select(.content.number == $num) | .id")
  gh project item-edit --project-id "$PROJECT_ID" --id "$item" --field-id "$FIELD_ID" --number "$pts"
done