#!/usr/bin/env bash
# Reads all four files from the vault bucket.
# Where: CloudShell, while switched to PowerPlantAuditRole
# Author: Gresa Hisa
set -euo pipefail

ACCOUNT_ID=$(aws sts get-caller-identity --query Account --output text)
B=wareville-powerplant-vault-$ACCOUNT_ID

for f in ops-access.txt password.txt powerplant-status.txt techo-notes.txt; do
  echo "== $f"; aws s3 cp "s3://$B/$f" -; echo
done
