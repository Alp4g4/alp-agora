#!/usr/bin/env bash
# Creates or updates the AlpAcademy labels.
# Usage: sync-labels.sh [owner/repo]   (default: the repository of the current directory)
set -euo pipefail

repo=${1:-$(gh repo view --json nameWithOwner -q .nameWithOwner)}

while IFS='|' read -r name color description; do
	gh label create "$name" --repo "$repo" --color "$color" --description "$description" --force </dev/null
	echo "synced $name"
done <<'LABELS'
type:story|5319E7|A product story: what is needed and why
type:tech|1D76DB|A technical spec: how to build it
status:draft|CFD3D7|Being defined or written
status:to-validate|FBCA04|Waiting for human approval
status:ready|0E8A16|Approved, ready for the next step
status:in-progress|0052CC|Work in progress
status:in-review|C5DEF5|Result being reviewed
input-needed|D93F0B|Blocked, waiting for a human answer
skill:go|BFDADC|Load the go-clean-architecture skill
skill:go-sql|BFDADC|Load the go-sql skill
skill:go-ssr|BFDADC|Load the go-ssr skill
skill:ui-ux-design|BFDADC|Load the ui-ux-design skill
skill:clean-coder|BFDADC|Load the clean-coder skill
LABELS
