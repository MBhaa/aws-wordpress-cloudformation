#!/bin/bash
# deploy.sh - check the template, then create a change set (you review it before it runs)
# Usage in CloudShell:  bash deploy.sh
set -euo pipefail

STACK="wp-stack"
FILE="wordpress.yaml"

echo "1/2 Checking the template ..."
aws cloudformation validate-template --template-body "file://$FILE" > /dev/null
echo "    The template is valid."

args=(--stack-name "$STACK" --template-file "$FILE" --no-execute-changeset --no-fail-on-empty-changeset)
if [ -n "${DBPASS:-}" ]; then
  args+=(--parameter-overrides "DBPassword=$DBPASS")
fi

echo "2/2 Creating a change set ..."
aws cloudformation deploy "${args[@]}"
echo "Now open CloudFormation > $STACK > Change sets. Review it, then click Execute change set."
