# Vulnerabilities 101

[Easy rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Does the supplied advisory apply to this installed build?**

## Evidence review

1. Identify the exact product, distribution, package revision and enabled component from the managed inventory. Keep upstream and distribution versions in separate fields.
2. Compare against the vendor’s remediation record for the same release branch. An older upstream label can contain a backported fix. Record any unverified component prerequisites.

## Is the advertised version affected?

> **Illustrative evidence** · A package banner resembles a version named in an advisory.

1. Read the complete installed package revision from the asset inventory. Preserve distribution suffixes because they distinguish vendor builds.
2. Compare it with the vendor's fixed release for the same distribution branch. Upstream version strings may omit backported fixes.
3. Check whether the relevant component is installed and enabled. Keep package status separate from feature availability.

**Interpretation** — A vendor-confirmed fixed revision can clear a version-only alert. Missing build data means the result remains unverified.

## Assessment

> **Potential impact** · A version-only decision can waste maintenance time or incorrectly close a real exposure.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Base remediation status on vendor-supported fixed revisions and approved configuration records. |

## Retest

Compare an affected build and a vendor-patched backport. The final decision should explain the differing evidence.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

## Room objective
This completed room defines vulnerabilities and explains how to identify, assess, and remediate them. It distinguishes a weakness in a system from the threat actor or event that could exploit it and from the resulting risk.

## Assessment workflow
1. **Identify the asset and version.** Record product, version, configuration, exposure, and business role. A version string alone may be inaccurate.
2. **Find candidate weaknesses.** Use the room's references or scanner results to identify relevant advisories. Confirm affected versions and prerequisites from authoritative sources.
3. **Validate safely.** Check whether the weakness is present using a non-destructive test in the authorized lab. A scanner finding can be a false positive.
4. **Assess impact.** Determine confidentiality, integrity, and availability consequences, required privileges, attack complexity, and exposure. Use CVSS as one input, not a complete business-risk decision.
5. **Prioritize remediation.** Consider exploit availability, internet exposure, asset criticality, compensating controls, and patch feasibility.
6. **Verify the fix.** Apply the patch or configuration change, then repeat the same check and confirm the vulnerable condition is removed.

## Vocabulary
A vulnerability is the weakness; a threat is the potential cause of harm; risk combines likelihood and impact. A CVE identifies a publicly catalogued issue but does not prove that a particular host is affected.

## Verify a CVE candidate
Record product/version and configuration, then compare with vendor advisory affected versions and prerequisites. Check for backported fixes or disabled vulnerable features. Validate with a non-destructive check from the room and preserve scanner output plus manual confirmation. Prioritize using exploitability, exposure, asset value, and compensating controls—not CVSS alone. After patching, rerun the identical check and verify the version/configuration changed.

</details>

[Back to Easy rooms](../)

---

<div align="center">

**Author | Gresa Hisa**

</div>
