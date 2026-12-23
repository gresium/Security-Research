# IAM Home Alone

**Platform:** TryHackMe (Advent of Cyber 2026)
**Category:** Cloud security, AWS IAM
**Techniques:** IAM enumeration, role assumption, S3 looting, Lambda invocation

## Summary

Starting from a low-privilege IAM user, I assumed two roles and unlocked the PowerPlant control system. The first role could read an S3 bucket that stored both the name of a more useful role and a plaintext access code. The second role could invoke the Lambda function that accepts that code.

No software vulnerability was needed. Every step used permissions that had been granted on purpose.

## Contents

1. [Scope and starting point](#scope-and-starting-point)
2. [Background](#background)
3. [Attack path](#attack-path)
4. [What I did where](#what-i-did-where)
5. [Scripts](#scripts)
6. [Answers](#answers)
7. [Findings](#findings)
8. [Remediation](#remediation)
9. [Detection](#detection)
10. [MITRE ATT&CK mapping](#mitre-attck-mapping)
11. [Lessons learned](#lessons-learned)

## Scope and starting point

| | |
|---|---|
| Target | TryHackMe lab AWS account `<ACCOUNT_ID>` |
| Starting access | Console login as IAM user `<ACCOUNT_ID>` |
| Goal | Unlock the PowerPlant control systems |
| Tools | AWS Console, CloudShell, AWS CLI |
| Services touched | IAM, STS, S3, Lambda |

## Background

| Term | Meaning |
|---|---|
| IAM user | Identity with long-term credentials |
| IAM role | Identity without its own password or permanent keys. Whoever assumes it gets temporary credentials |
| Permissions policy | What an identity may do |
| Trust policy | Who may assume a role |
| Permissions boundary | The maximum an identity can be granted. An action needs both the policy and the boundary to allow it |
| `sts:AssumeRole` | The call that exchanges your identity for a role's temporary credentials |

While a role is active, its permissions replace the user's. They are not added together.

## Attack path

```text
IAM user <ACCOUNT_ID>
  |-- sts:AssumeRole --> PowerPlantAuditRole
  |                        `-- s3:GetObject --> wareville-powerplant-vault-<ACCOUNT_ID>
  |                              |-- ops-access.txt : name of the second role
  |                              `-- password.txt   : access code
  `-- Switch role ----> PowerPlantOpsRole
                           `-- invoke --> PowerPlantUnlock (Lambda) --> flag
```

## What I did where

| # | Where | What I did | Result |
|---|---|---|---|
| 1 | IAM > Dashboard | Checked what my user can see | Two access denied errors, caused by a permissions boundary |
| 2 | IAM > IAM users | Listed the users | 6 users, only mine active |
| 3 | IAM > IAM users > my user > Permissions | Checked my own permissions | `TempUserPolicy`, a boundary, 1 group, no MFA |
| 4 | IAM > Roles | Looked for roles to assume | 28 roles, target: `PowerPlantAuditRole` |
| 5 | Account menu > Switch role | Switched to `PowerPlantAuditRole` | First escalation |
| 6 | IAM > Roles > `PowerPlantAuditRole` > Trust relationships | Checked who may assume it | Only my user |
| 7 | Same role > Permissions > `PowerPlantAuditAccess` | Checked what it can do | Read access to the vault bucket |
| 8 | S3 > `wareville-powerplant-vault-<ACCOUNT_ID>` | Opened the bucket | 4 text files |
| 9 | CloudShell | Read all 4 files | Second role name and access code |
| 10 | Account menu > Switch role | Switched to `PowerPlantOpsRole` | Second escalation |
| 11 | Lambda > Event Functions | Listed the functions | `PowerPlantUnlock` |
| 12 | CloudShell | Invoked the function with the access code | Plant unlocked, flag returned |

## 1. Enumeration

**Where:** IAM > Dashboard, IAM users, Roles

The IAM dashboard returned access denied for `iam:GetAccountSummary` and `iam:ListAccountAliases`. The reason given was that no permissions boundary allows the action, so the user is limited by a boundary as well as by its own policy.

Listing users still worked. There are six, and only my own shows any activity or an access key.

My user has one directly attached customer managed policy, `TempUserPolicy`, a permissions boundary, membership in one group, and console access without MFA.

The account has 28 roles. Most on the first page are `AWSServiceRoleFor*` service-linked roles, which only the linked AWS service can assume, so I ruled them out as targets.

The `sts:AssumeRole` entry in my user's permissions pointed to the first role: **`PowerPlantAuditRole`**.

## 2. First escalation: PowerPlantAuditRole

**Where:** Account menu > Switch role, then IAM > Roles > `PowerPlantAuditRole` > Trust relationships

I used **Switch role** in the console with the account ID and the role name. The account menu then showed `PowerPlantAuditRole` as the active role, while I was still signed in as my original user.

The trust policy explains why this worked. It names my user as the only trusted principal:

```json
{
  "Effect": "Allow",
  "Principal": {
    "AWS": "arn:aws:iam::<ACCOUNT_ID>:user/<ACCOUNT_ID>"
  },
  "Action": "sts:AssumeRole"
}
```

The trust policy defines who may assume the role. The role's permissions policy defines what it can do afterwards.

## 3. Reading the vault

**Where:** the role's Permissions tab, then S3, then CloudShell

The inline policy `PowerPlantAuditAccess` lets the role list every bucket and read one of them.

| Action | Resource |
|---|---|
| `s3:ListAllMyBuckets`, `s3:GetBucketLocation` | `*` |
| `s3:ListBucket`, `s3:GetObject` | `wareville-powerplant-vault-<ACCOUNT_ID>` and its objects |

The bucket is listed twice because `s3:ListBucket` applies to the bucket ARN and `s3:GetObject` applies to the objects (`/*`).

The bucket held four text files. I read them all from CloudShell:

```bash
B=wareville-powerplant-vault-<ACCOUNT_ID>
for f in ops-access.txt password.txt powerplant-status.txt techo-notes.txt; do
  echo "== $f"; aws s3 cp s3://$B/$f -; echo
done
```

| File | What it gave me |
|---|---|
| `ops-access.txt` | The second role: `PowerPlantOpsRole` |
| `password.txt` | The access code: `TechoWasHere99` |
| `powerplant-status.txt` | Control systems are locked, last operator session: Techo |
| `techo-notes.txt` | Techo's note about keeping the access code off synced systems |

## 4. Second escalation: PowerPlantOpsRole

**Where:** Account menu > Switch role, then Lambda > Event Functions

I switched to `PowerPlantOpsRole` in the console. The console authorises a role switch with the original user's credentials, even when another role is active, so this was a second direct assumption from my user and not role chaining.

The role could see the Lambda functions, including `PowerPlantUnlock`.

## 5. Unlocking the plant

**Where:** Lambda > `PowerPlantUnlock`, then CloudShell

The function compares the `password` field of the incoming event with its `EXPECTED_PASSWORD` environment variable:

```python
expected = os.environ['EXPECTED_PASSWORD']
password = (event or {}).get('password', '')
```

Without the right code it returns `ACCESS DENIED`. I invoked it with the code from the vault:

```bash
aws lambda invoke --region us-east-1 --function-name PowerPlantUnlock \
  --cli-binary-format raw-in-base64-out \
  --payload '{"password":"TechoWasHere99"}' out.json && cat out.json
```

Output, formatted for readability:

```json
{
  "status": "ACCESS GRANTED",
  "components": [
    "[X] Reactor Core - UNLOCKED",
    "[X] Cooling System - UNLOCKED",
    "[X] Turbine Control - UNLOCKED",
    "[X] Main Gate - UNLOCKED",
    "[X] Security Doors - UNLOCKED"
  ],
  "flag": "THM{th3_f1n4l_sh0wd0wn}"
}
```

All five components were unlocked.

## Scripts

| File | Run it as | What it does |
|---|---|---|
| [`01-read-vault.sh`](scripts/01-read-vault.sh) | `PowerPlantAuditRole` | Reads the four vault files |
| [`02-unlock-plant.sh`](scripts/02-unlock-plant.sh) | `PowerPlantOpsRole` | Invokes `PowerPlantUnlock` with the access code |
| [`full-chain.sh`](scripts/full-chain.sh) | Starting IAM user | The whole path from the CLI, including both role switches |

The first two contain the commands I ran in CloudShell. I did the role switches in the console, so `full-chain.sh` is an equivalent, not a log of my session.

## Answers

| Question | Answer |
|---|---|
| Name of the first role | `PowerPlantAuditRole` |
| Name of the second role, found in the vault file | `PowerPlantOpsRole` |
| Flag | `THM{th3_f1n4l_sh0wd0wn}` |

## Findings

Severity is my own assessment, based on impact in this environment.

| # | Finding | Severity | Impact |
|---|---|---|---|
| 1 | Access code stored in plaintext in S3 | High | Anyone who can read the bucket gets the code that unlocks the plant |
| 2 | Low-privilege user can assume both PowerPlant roles | High | One compromised user reaches the vault and the controls |
| 3 | Role name documented next to the access code | Medium | One bucket gives an attacker the rest of the path |
| 4 | Expected password held in a Lambda environment variable | Medium | Readable by anyone with `lambda:GetFunctionConfiguration` on the function, unless they are blocked from its KMS key |
| 5 | Console access without MFA | Medium | A stolen password is enough to log in |

Findings 1 and 2 form the full chain. Fixing either one breaks this attack path.

## Remediation

**1. Move the access code to Secrets Manager.** Delete `password.txt` including old object versions, and rotate the code, because it has to be treated as compromised.

**2. Tighten the role trust.** Trust only the operators who need the role, and require MFA:

```json
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Principal": {
        "AWS": "arn:aws:iam::<ACCOUNT_ID>:user/<OPERATOR>"
      },
      "Action": "sts:AssumeRole",
      "Condition": {
        "Bool": { "aws:MultiFactorAuthPresent": "true" }
      }
    }
  ]
}
```

**3. Keep operational notes and secrets apart.** Audit access should not include credentials.

**4. Read the secret at runtime.** Give only the function's execution role access to it, instead of using an environment variable:

```json
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Action": "secretsmanager:GetSecretValue",
      "Resource": "arn:aws:secretsmanager:us-east-1:<ACCOUNT_ID>:secret:powerplant/unlock-*"
    }
  ]
}
```

**5. Enforce MFA** for every console user, and prefer federated access over long-term IAM users.

## Detection

| Activity | CloudTrail event | Logged by default |
|---|---|---|
| Listing users and roles | `ListUsers`, `ListRoles` | Yes |
| Assuming a role via CLI | `AssumeRole` | Yes |
| Switching role in the console | `SwitchRole` | Yes |
| Reading vault files | `GetObject` | No, S3 data event |
| Running the unlock function | `Invoke` | No, Lambda data event |

Useful alerts:

- A user assumes a PowerPlant role for the first time.
- The same user takes on two different roles within a short time.
- `password.txt` or anything else in the vault bucket is read. This needs S3 data events enabled.

## MITRE ATT&CK mapping

| Step | Technique |
|---|---|
| Log in as the IAM user | T1078.004 Valid Accounts: Cloud Accounts |
| List users | T1087.004 Account Discovery: Cloud Account |
| Assume the roles | T1548.005 Abuse Elevation Control Mechanism: Temporary Elevated Cloud Access |
| List the vault objects | T1619 Cloud Storage Object Discovery |
| Read the vault files | T1530 Data from Cloud Storage |
| Find the access code in a file | T1552.001 Unsecured Credentials: Credentials In Files |
| List the Lambda functions | T1526 Cloud Service Discovery |
| Invoke the unlock function | T1648 Serverless Execution |

## Lessons learned

- `sts:AssumeRole` can look harmless in a policy. What matters is what the target role can do.
- Check both sides of a role: the trust policy and the permissions policy.
- Read-only access is still dangerous when the readable data contains secrets.

---

<p align="center">
  <b>Author</b><br>
  Gresa Hisa
</p>
