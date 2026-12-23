# Mother's Secret

[Easy rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Where does MU-TH-UR enforce the operator’s role?**

## Evidence review

1. Compare the Nostromo interface’s visible options with the supplied source. Identify the branch that controls what the operator sees and note the identity source it uses.
2. Trace the corresponding operation to its server-side permission decision. Match the action name with an existing audit event. Separate hiding a control from preventing an unapproved operation.

## Tracing a Nostromo decision

> **Illustrative evidence** · The MU-TH-UR interface hides a function after a role change.

1. Locate the hidden control in the supplied interface code. Record the role condition that decides whether the user sees it.
2. Trace the associated application action to the server handler. Identify where the server obtains the identity used in its permission decision.
3. Compare that decision with existing application audit events for the role. A hidden control only documents presentation behaviour.

**Interpretation** — If server enforcement cannot be verified, document the UI restriction and the remaining evidence gap separately.

## Assessment

> **Potential impact** · Interface-only restrictions can give the crew a false impression that sensitive ship functions are protected.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Use centrally enforced permissions on each operation and record the acting identity and result. |

## Retest

Review authorised and unauthorised role fixtures at the server boundary. Denied cases must leave ship state unchanged.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

## Room objective

Investigate the fictional TryHackMe Cargo Star Ship (THMCSS) Nostromo and its compromised computer system, MU-TH-UR 6000. The room combines web-application testing with code analysis. TryHackMe's public room page recommends prior SAST and DAST experience.

## Environment and tools

The official setup calls for both an AttackBox (unless using a VPN-connected machine) and the deployable lab machine. Allow approximately 3–4 minutes for the target to boot. Open the target's IP in the lab browser on port 80.

Use the room's provided web application and any source/artifacts exposed by its tasks. Typical investigation tools include a browser, Burp Suite for HTTP requests, and a source editor/search utility if the room provides code. Follow the task's actual artifact/tool instructions; the publicly accessible room page gates later task content behind Premium access, so no unverified exploit chain is asserted here.

## Verified setup workflow

1. Start the AttackBox or connect your own machine to the TryHackMe VPN.
2. Start the Nostromo lab machine and wait for it to finish booting.
3. Copy the machine IP shown by TryHackMe and browse to the application URL shown in the room.
4. Map the visible application routes and capture normal requests before testing.
5. When a task provides source code, trace user-controlled input to the sensitive operation, then reproduce the behavior only against this lab. Record both the code path and the HTTP evidence.
6. Submit answers based on the supplied task evidence. Keep the test within the Nostromo machine and stop it when finished.

## Research boundary

The room overview and lab setup are publicly visible, but its detailed tasks are subscription-gated on TryHackMe's page. This README therefore documents the verified objective and setup, rather than inventing task payloads or flags.

</details>

[Back to Easy rooms](../)

---

<div align="center">

**Author | Gresa Hisa**

</div>
