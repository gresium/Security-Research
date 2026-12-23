# Day 23 — S3cret Santa

**Room:** S3cret Santa  
**Focus:** AWS security  
**Status:** Completed

---

## Objective

I completed the room's practical investigation and recorded both the steps I followed and the evidence that answered the questions. The notes below describe the lab workflow so I can repeat the reasoning later, not just copy a result.

## Walkthrough

I began with the configured AWS identity and checked the account context:

```bash
aws sts get-caller-identity
```

I reviewed IAM concepts, then listed the inline policy attached to the room's user and inspected its permissions. Next I retrieved the bucketmaster role policy to see which actions it allowed. The role permitted object and bucket operations, plus a separate action to list buckets.

In the lab, I assumed the bucketmaster role using the room-provided temporary session credentials, verified the active identity, listed buckets, and inspected the designated secret bucket. I downloaded `cloud_password.txt` and read its contents to find the final answer. Temporary session keys and secret values are not included in this public repository; the room's returned flag is recorded.

## Answers and findings

- - Account shown by STS: `123456789012`
- - IAM permissions document: policy
- - User policy: `SirCarrotbanePolicy`
- - Additional role action: `ListAllMyBuckets`
- - Retrieved flag: `THM{more_like_sir_cloudbane}`
- - Temporary AWS session credentials and secret contents omitted.

## What I learned

AWS security is easier to investigate when I connect each result to the evidence that produced it. I recorded the relevant command or UI location, checked the result in the lab, and kept assumptions separate from observations. Values that are room-only passwords or temporary credentials are omitted from this public write-up.

---

<div align="center">

**Author | Gresa Hisa**

</div>
