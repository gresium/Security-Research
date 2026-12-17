# Mother's Secret

**Difficulty:** Easy
**Platform:** TryHackMe
**Official room:** Mother's Secret

## Room objective

Investigate the fictional TryHackMe Cargo Star Ship (THMCSS) Nostromo and its compromised computer system, MU-TH-UR 6000. The room combines web-application testing with code analysis. TryHackMe's public room page recommends prior SAST and DAST experience.

## Environment and tools

The official setup calls for both an AttackBox (unless using a VPN-connected machine) and the deployable lab machine. Allow approximately 3–4 minutes for the target to boot. Open the target's IP in the lab browser on port 80.

Use the room's provided web application and any source/artifacts exposed by its tasks. Typical investigation tools include a browser, Burp Suite for HTTP requests, and a source editor/search utility if the room provides code. Follow the task's actual artifact/tool instructions; the publicly accessible room page gates later task content behind Premium access, so no unverified exploit chain is asserted here.

## Verified setup workflow

1. Start the AttackBox or connect your own machine to the TryHackMe VPN.
2. Start the Nostromo lab machine and wait for it to finish booting.
3. Copy the machine IP shown by TryHackMe and browse to `
4. Map the visible application routes and capture normal requests before testing.
5. When a task provides source code, trace user-controlled input to the sensitive operation, then reproduce the behavior only against this lab. Record both the code path and the HTTP evidence.
6. Submit answers based on the supplied task evidence. Keep the test within the Nostromo machine and stop it when finished.

## Research boundary

The room overview and lab setup are publicly visible, but its detailed tasks are subscription-gated on TryHackMe's page. This README therefore documents the verified objective and setup, rather than inventing task payloads or flags.

## Practical analysis workflow

Treat each scenario as a small risk assessment. Identify the asset, the actor, the action, and the security property at stake; then map the evidence to confidentiality, integrity, or availability. Distinguish a weakness from a threat and from the resulting business impact. State assumptions explicitly instead of treating every risk as equally likely.

For each proposed control, name who owns it, how it reduces likelihood or impact, and what evidence would show that it works. Prefer layered controls: prevention, detection, response, and recovery. In a real assessment, record scope and authorization before testing, preserve evidence, and avoid collecting personal data that is not needed.
