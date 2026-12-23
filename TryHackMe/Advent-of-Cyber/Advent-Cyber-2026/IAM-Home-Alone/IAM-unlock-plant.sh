#!/usr/bin/env bash
# Invokes the PowerPlantUnlock Lambda function with the access code from password.txt.
# Where: CloudShell, while switched to PowerPlantOpsRole
# Usage: ./02-unlock-plant.sh [access code]
# Author: Gresa Hisa
set -euo pipefail

CODE=${1:-TechoWasHere99}

aws lambda invoke --region us-east-1 --function-name PowerPlantUnlock \
  --cli-binary-format raw-in-base64-out \
  --payload "{\"password\":\"$CODE\"}" out.json
cat out.json; echo
