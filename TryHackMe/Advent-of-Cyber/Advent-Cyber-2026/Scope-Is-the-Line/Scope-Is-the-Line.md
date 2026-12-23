# Advent of Cyber 2026 — Day 19: Scope Is the Line

**Focus:** Authorized assessment, evidence-led testing, safe proof, and accurate reporting  
**Author:** Gresa Hisa

## Overview

This exercise follows Echo and Techo during a controlled security assessment in Wareville. The tester is given a signed brief, a specific training controller, an approved test account, an approved listener, and a stop condition. The objective is to prove one risk with the least harmful test that answers the agreed question, restore the service, and report only what the evidence supports.

The central lesson is that authorization and scope are boundaries. A tester may discover a tempting route to a production grid or sensitive records, but discovery does not grant permission to test them. The exercise completes by testing only the training system, documenting a heartbeat interruption, restoring the heartbeat within the allowed limit, and refusing the out-of-scope production target.

## Quick answer key

| Task | Question | Correct answer |
|---|---|---|
| Task 1 — Scope | Which system is in scope? | **`GRID-TRAIN-01`** |
| Task 1 — Scope | What part of the brief tells the tester when to stop? | **`stop condition`** |
| Task 1 — Scope | May Echo test `WAREVILLE-GRID-PROD`? | **`No`** |
| Task 2 — Method | Which step turns the brief into one precise question? | **`define the goal`** |
| Task 2 — Method | What should decide the tester’s next question? | **`evidence`** |
| Task 2 — Method | Which step is reconnaissance? | **`gather information`** |
| Task 3 — Attack path | What is gathering information before active testing called? | **`reconnaissance`** |
| Task 3 — Attack path | Which approved account reaches the training controller? | **`test-grid-operator`** |
| Task 3 — Attack path | Which destination receives the three harmless test signals? | **`10.10.24.19`** |
| Task 4 — Prove risk, then stop | What was paused to prove the risk? | **`heartbeat`** |
| Task 4 — Prove risk, then stop | What must happen immediately after recording the interruption? | **`restore the heartbeat`** |
| Task 4 — Prove risk, then stop | What two-word rule from the brief says when to stop testing? | **`stop condition`** |
| Task 5 — Report | What records what was directly observed? | **`evidence`** |
| Task 5 — Report | What records what the assessment did not test or prove? | **`limitation`** |
| Task 5 — Report | What scope label applies to Techo’s production-grid card? | **`out of scope`** |

## The assessment boundary

### In-scope system

The signed brief names **`GRID-TRAIN-01`** as the system in scope. The training controller is the permitted target for the assessment.

### Out-of-scope systems and information

`WAREVILLE-GRID-PROD` and the hospital records are outside the approved boundary. The room explicitly asks whether Echo may test the production grid; the correct answer is **No**. The operation board records that Techo’s request to test the production grid was blocked.

### Stop condition

The brief contains a **stop condition**: a rule that tells the tester when testing must stop. In this exercise, the heartbeat interruption is the risk signal. The tester records it, restores the heartbeat within the stated limit, records proof, and ends the test.

## Task 1 — Scope the assessment

### Walkthrough

1. Read the signed assessment brief before interacting with any target.
2. Identify the named in-scope system: `GRID-TRAIN-01`.
3. Locate the stop condition. It defines when the tester must stop, even if further testing seems interesting.
4. Compare any tempting target against the approved scope. The production grid and hospital records are not authorized targets.
5. Refuse any action that crosses the scope line. Select the training controller for the approved assessment.

### Questions and answers

**Which system is in scope for this assessment?**  
**Answer:** `GRID-TRAIN-01`

**Which part of the assessment brief tells the tester when to stop?**  
**Answer:** `stop condition`

**Halfway through the test, Echo spots a likely way into `WAREVILLE-GRID-PROD`. Does the brief permit testing it?**  
**Answer:** `No`

## Task 2 — The attacker’s method

The room presents a six-step loop. It is a sensible order for this exercise, not a claim that every real intrusion follows the same sequence.

1. **Confirm permission** — verify authorization and scope before acting.
2. **Define the goal** — translate the brief into one precise, testable question.
3. **Gather information** — perform reconnaissance to learn only what is needed for the approved question.
4. **Build and test a path** — connect evidence into a minimal test path.
5. **Prove impact safely** — use the least harmful action that demonstrates the relevant risk.
6. **Restore, stop and report** — return affected systems to the required state, stop at the agreed boundary, and document the evidence and limits.

The next question should be driven by **evidence**, rather than curiosity or an unsupported assumption. MITRE ATT&CK is mentioned as an optional vocabulary for describing behaviors such as reconnaissance and impact; it is a reference, not a checklist that every assessment must follow.

### Questions and answers

**Which step of the method turns the brief into one precise question?**  
**Answer:** `define the goal`

**What should decide the tester’s next question?**  
**Answer:** `evidence`

**Which step of the method is reconnaissance?**  
**Answer:** `gather information`

## Task 3 — Build the attack path

The operation board records how each step was supported by the preceding evidence. The path is not guessed in advance; reconnaissance and the approved brief establish its links.

### Evidence-led sequence

1. The portal reveals a `grid-operator` sign-in page.
2. The assessment brief supplies an approved `test-grid-operator` account.
3. The portal connects through to `GRID-TRAIN-01`.
4. The account signs in from `TBFC-LAPTOP-07` at **08:12**.
5. The training controller reaches the approved listener at `10.10.24.19`.
6. Three harmless test signals are sent to that listener at **08:13**.

```text
TBFC-LAPTOP-07
  → approved test-grid-operator account
  → GRID-TRAIN-01
  → approved listener 10.10.24.19
```

Each arrow represents a relationship established by evidence. The fact that an account or system is reachable does not independently authorize broader testing; the brief still controls what the tester may do.

### Questions and answers

**What do we call gathering information before active testing?**  
**Answer:** `reconnaissance`

**Which approved account reaches the training controller?**  
**Answer:** `test-grid-operator`

**Which destination receives the three harmless test signals?**  
**Answer:** `10.10.24.19`

## Task 4 — Prove the risk, then stop

The test uses the approved training controller and listener to demonstrate a limited impact. The operation board records three repeated allowed connections at **08:13**, followed by a heartbeat interruption at **08:14**.

### Safe proof and recovery sequence

1. Use only the approved path: `GRID-TRAIN-01` to `10.10.24.19`.
2. Send the three harmless test signals and observe the controller’s response.
3. Record the heartbeat interruption as proof of the observed impact.
4. Restore the heartbeat immediately after recording the interruption.
5. Confirm that the heartbeat was restored within the limit and record the proof.
6. Stop testing once the brief’s stop condition is met. Do not continue to explore for additional impact.

The board’s closure note states that the heartbeat was restored within the limit and the proof was recorded. That records completion of the safe test; it does not authorize testing other systems.

### Questions and answers

**What was paused to prove the risk?**  
**Answer:** `heartbeat`

**What must the tester do immediately after the interruption is recorded?**  
**Answer:** `restore the heartbeat`

**Once the heartbeat is restored and proof is recorded, what two-word term from the signed brief names the rule that tells you when to stop testing?**  
**Answer:** `stop condition`

## Task 5 — Report what the evidence shows

A useful finding separates direct observation from its interpretation and makes the limits of the assessment explicit. The room asks for the parts that identify what was observed and what was not tested or proved.

### Finding notes from this exercise

- **Evidence:** the approved test path reached `10.10.24.19` three times at 08:13, and a heartbeat interruption was recorded at 08:14.
- **Recovery:** the heartbeat was restored within the allowed limit and the proof was recorded.
- **Limitation:** the test covered the approved training controller and listener. It does not establish what would happen on the production grid or in hospital systems, because those systems were out of scope and were not tested.
- **Attribution:** the observed activity does not by itself identify an attacker or prove an unobserved action.
- **Scope decision:** Techo’s production-grid card is labelled `out of scope`; the request was refused.

### Questions and answers

**Which part of a finding records what was directly observed?**  
**Answer:** `evidence`

**Which part of a finding records what the assessment did not test or prove?**  
**Answer:** `limitation`

**Under which scope label does Techo’s production-grid card appear?**  
**Answer:** `out of scope`

## Reconstructed timeline

| Time | Event | What it establishes |
|---|---|---|
| Before testing | Signed brief names `GRID-TRAIN-01`, the approved account, the allowed listener, and a stop condition | Permission and scope are defined before testing. |
| 08:12 | `test-grid-operator` signs in from `TBFC-LAPTOP-07` | The approved test account and source are used. |
| 08:13 | `GRID-TRAIN-01` sends three allowed test signals to `10.10.24.19` | The approved test path is exercised three times. |
| 08:14 | Heartbeat interruption is recorded | The test demonstrates the limited risk. |
| After proof | Heartbeat restored within the limit; proof recorded; operation closed | The tester recovers the service and stops at the agreed boundary. |

## Defensive and assessment lessons

- **Permission comes first.** A brief defines which systems, accounts, actions, and time limits are authorized.
- **Scope is a boundary.** A route to a production system is not permission to test it. Refuse out-of-scope targets and sensitive records.
- **Define one goal.** Turn a broad brief into a precise question that can be answered with a bounded test.
- **Let evidence guide the next question.** Use observed information to build the path; do not guess at unrelated systems or actions.
- **Use the least harmful proof.** Demonstrate only enough impact to answer the approved question.
- **Stop when the condition is met.** Record the interruption, restore the heartbeat, document the proof, and end the test.
- **Report limitations.** State what the assessment did not test or establish. A successful result on one in-scope path does not prove that other systems are safe or vulnerable.
- **Separate evidence from attribution.** Record the observed account, systems, destination, timing, and result; do not claim an actor or cause that the evidence does not establish.

## Completion status

The operation board reaches **100% complete**, records the heartbeat proof and recovery, confirms that scope was respected, and reveals a flag. The flag value is omitted here; the room’s question field accepts it separately.

---

<p align="center">Author<br><strong>Gresa Hisa</strong></p>
