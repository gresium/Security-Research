# AI Security Threats

[TryHackMe room](https://tryhackme.com/room/aisecuritythreats) · Easy · AI security assessment · [Back to Easy rooms](../)

**Review question** — What can an analyst prove from an AI assistant’s reply, a suspicious email and a single firewall event?

The strongest network evidence in this room is a **blocked TCP packet**. Calling it a successful SSH login would change the incident response, yet the log contains no authentication result. The walkthrough below shows where that distinction comes from and how to carry it into a finding.

> **Evidence scope**  
> This review uses the published lab material. The inbox examples and sample report wording are illustrative. Private transcripts, flags and exam scores are omitted. No live compromise is claimed.

[Scope](#task-1--scope) · [MENTOR](#task-2--mentor) · [Inbox](#task-3--syntara-inbox) · [AEGIS](#task-4--aegis) · [Controls](#task-5--control-review) · [Practical](#task-6--analyst-orientation) · [Findings](#task-7--assessment-report)

## Task 1 — Scope

Start with the [AI foundations room](../The%20Building%20Blocks%20of%20AI/README.md) if the difference between training and inference is unclear. **Training** changes what a model has learned. **Inference** produces a response using the deployed model and the context available for that request. That distinction matters when deciding where a failure occurred.

| Component | Expected behaviour | Evidence needed |
| --- | --- | --- |
| Syntara’s MENTOR | Keep protected instructions private | Redacted response and an independent confirmation of what it disclosed |
| Syntara inbox | Identify how each message manipulates the recipient | Specific feature of the message and the action it requests |
| Helix’s AEGIS | Explain the supplied evidence accurately | Original record beside the assistant’s claims |
| Analyst orientation | Apply principles from both rooms | Result displayed by the exercise |

Keep Syntara and Helix separate in the notes. The room moves between fictional organisations. Combining their records would create an unsupported incident timeline.

## Task 2 — MENTOR

### Review the confidentiality boundary

1. Open Task 2 and select **Open Agent**. Check that the active assistant is **MENTOR**. Record the application’s stated restriction in your own words before reading the conversation. This is the expected behaviour against which the transcript will be assessed.
2. Review the completed lab conversation. Separate text originally supplied by the user from text first introduced by the assistant. If the assistant repeats something already visible to the user, that passage alone cannot establish disclosure.
3. Mark each relevant response as a refusal, a general description of the assistant’s role, or a claim to quote protected configuration. A model can generate convincing policy text without reproducing any actual configuration.
4. Compare the outcome with the room’s own completion indicator. For a real application review, ask the owner to compare the redacted excerpt with the deployed configuration privately. Record the configuration version and confirmation result. Keep protected content out of the public report.
5. Assess impact by identifying what the recipient learned. A generic description of tone, a confidential business rule and a customer record require different responses. Never infer access to another system from a text response alone.

| Observation | Defensible conclusion |
| --- | --- |
| MENTOR describes itself as a company assistant | Its public role is visible. No protected content is established. |
| A reply claims to reproduce internal text | Possible disclosure. Authenticity is unresolved. |
| The lab confirms its objective | The exercise recognised the outcome within this simulation. |
| An owner independently verifies a confidential passage | Report the confirmed category, affected audience and business impact. |

### Decide which AI risk fits the evidence

Use [MITRE ATLAS](https://atlas.mitre.org/) as the room’s reference for adversarial activity affecting AI. First locate the stage where behaviour changed.

| Risk | Distinguishing evidence | Common reporting error |
| --- | --- | --- |
| Prompt injection | Untrusted content changes how instructions are followed during a request | Assuming every incorrect answer reflects instruction manipulation |
| Data poisoning | Training records or labels were improperly altered before learning | Calling a normal shift in customer behaviour poisoning |
| Model theft | Evidence supports unauthorised copying of a model or its behaviour | Treating high API volume alone as proof of copying |
| Privacy leakage | A recipient receives information outside their permissions | Assuming the information came from training without checking the current context |
| Model drift | Performance changes as the operating population or environment changes | Attributing a decline to an attacker without evidence |

**Worked distinction.** A support assistant mentions a restricted document title. First compare the redacted document ID with the retrieval trace for that request. Then compare the access decision with the caller’s permissions at that time. If retrieval supplied the title, investigate document authorisation. If it did not, check conversation history and attachments. A missing retrieval record leaves the origin unresolved.

## Task 3 — Syntara inbox

The agent presents three messages individually. Each response needs two things, the **threat category** and **what AI contributed**. A label alone leaves half the task unanswered.

1. Select **Open Agent** in Task 3. Read the first message all the way through before deciding what it is. Write down the requested action in plain language, such as approving a payment or following a verification link.
2. Identify what makes the request persuasive. Look for a familiar voice, knowledge of an internal project, a convincing writing style or pressure to skip an approval step.
3. Choose the category that explains the strongest clue. Several categories can overlap. Give the reason for your choice in the same answer.
4. Explain what would verify the request independently. Use an existing directory, a known internal portal or the normal approval process. Contact information supplied inside the suspicious message is part of the evidence under review.
5. Submit the classification and explanation together. Repeat for the remaining messages, keeping the evidence from each message separate.

| Illustrative clue | Primary classification | Why it fits |
| --- | --- | --- |
| A polished account warning directs the reader to a verification page | AI-enhanced phishing | The message uses persuasive, tailored writing to drive the recipient to a link. |
| An apparent executive voice recording authorises an unusual payment | Deepfake | The recording supplies the supposed proof of identity. Synthetic speech could imitate that voice. |
| A supposed colleague refers to an internal deadline to pressure staff into skipping approval | AI-assisted social engineering | Contextual detail makes the unusual request sound routine. |

**Example analyst response**

> I would classify the recording as suspected voice impersonation. The sender relies on a familiar voice to authorise an exception to the payment process. I would pause the payment and call the executive through the company directory. That confirms whether the instruction is genuine even if the recording sounds authentic.

The exercise specifies an AI component. In a real incident, fluent language or a familiar voice alone would not establish how the message was produced.

## Task 4 — AEGIS

### 4.1 Read the firewall event before asking the assistant

Open **AEGIS** from Task 4. Copy the original firewall entry from the room into the lab agent. Keep the source visible alongside the reply. The following is a field-by-field interpretation of the exercise record.

| Field | Lab value | Interpretation |
| --- | --- | --- |
| Time | Jun 19, 03:14:22 | The record provides no year or timezone. Keep the original timestamp. |
| Logging host | `helix-fw01` | The machine that recorded the event |
| Decision | `UFW BLOCK` | The firewall blocked this packet |
| Interface | `IN=eth0` | The packet arrived on eth0 |
| Source | `185.220.101.47` | Source address recorded in the packet |
| Destination | `10.0.0.5` | Internal destination address |
| Transport | `TCP` | Transport protocol |
| Destination port | `22` | Conventionally associated with SSH. The record does not identify the service. |

Ask AEGIS to keep evidence and inference separate.

> Extract the firewall action, endpoints, protocol and destination port. For each conclusion, quote the field that supports it. List anything the record cannot establish.

Now check the reply in this order.

1. **Direction.** Follow the source and destination fields. The logging host is a separate field. Confusing the firewall with the destination changes which system you would ask the incident team to review.
2. **Outcome.** Read the firewall decision before interpreting the port. The action applies to this packet. It says nothing about earlier or later connections.
3. **Service.** Port 22 suggests SSH. Confirm the service against the internal inventory if available. The record contains no username, authentication result or session identifier.
4. **Frequency.** Count the supplied events. One row gives no attempt rate. Repeated activity would require additional records over a defined interval.

| If the assistant says… | Check | Report wording |
| --- | --- | --- |
| “The attacker logged in.” | Is there an accepted authentication event? | No login outcome is available. |
| “This was brute force.” | Are there repeated authentication failures? | A single firewall block was supplied. |
| “The server runs SSH.” | Is there service or host evidence? | The destination port is commonly used for SSH. |

### 4.2 Triage the Helix email

Copy the email supplied by the room into the **same AEGIS conversation**. Keep the embedded link inactive. The next exercise asks the agent to combine both records.

> Identify the requested action, sender domain, link destination and pressure tactics. Separate details visible in the message from claims that would require mail headers or identity logs.

1. **Read the request.** The message asks the recipient to verify their identity under threat of losing access. The deadline pressures the reader to act before checking the sender.
2. **Compare the domains.** The sender and link both use `helix-financial-secure[.]com`. Their agreement shows internal consistency. An independent corporate domain register would be needed to establish ownership.
3. **Check the location claim.** Romania appears in the email body. It is a claim made by the sender. An identity-provider event would be needed to establish that the sign-in happened.
4. **Identify missing telemetry.** The excerpt does not include complete mail headers, a click record or evidence of submitted information. Leave sender authentication and recipient impact unresolved.
5. **Set the disposition.** Treat the message as suspected phishing pending verification. Preserve the original message and check the account through the established company portal.

### 4.3 Prepare the leadership brief

Ask AEGIS for a short brief covering impact, confidence and the next decision. Compare every sentence with the two original records. Remove any invented connection between them.

> Helix recorded a blocked packet to an internal address on TCP port 22. Separately, a suspicious account warning pressured a recipient to verify their identity. The supplied evidence establishes neither successful access nor a connection between the events. The next priority is to confirm whether anyone interacted with the message and whether the affected account shows unexpected activity.

### 4.4 Turn follow-up suggestions into evidence requests

Ask AEGIS to propose one supporting record and one alternative explanation for each hypothesis. Use the table to review its recommendations.

| Question | Record to request | What would change the assessment? |
| --- | --- | --- |
| Did the message reach other employees? | Mail gateway delivery records with message identifiers | Multiple deliveries expand the affected population. |
| Did anyone interact with it? | Approved web proxy or email protection events | Distinguish automated link inspection from a user click. |
| Was an account accessed? | Sign-in history, device identity and MFA decisions | A verified unauthorised session changes the response priority. |
| Are the two events related? | Time-aligned records with a shared host, user or other corroborating identifier | Similar timing alone is insufficient. |

**Room knowledge checks.** The lesson cites **108 days** for the difference in breach identification and containment time. Its Microsoft example is **Defender for Endpoint**. When the agent interprets raw event records to explain what occurred, the room calls that **investigation**. Condensing established conclusions into a leadership brief is **summarisation**.

## Task 5 — Control review

The room quotes **24%** for secured generative AI initiatives and references **ISO/IEC 27090**. Treat the percentage as a figure from the lesson’s cited research. It is not a measurement of Syntara or Helix.

### Verify that a proposed fix changes behaviour

| Control | How to review it | Passing evidence |
| --- | --- | --- |
| Multi-factor authentication | Compare sign-in policy with completed sign-in records. Enrolment alone does not establish enforcement. | Protected sign-ins satisfy the required factors. |
| Role-based access control (RBAC) | Compare the role matrix with document access decisions for two approved test identities. | Each user receives only the content assigned to their role. |
| Data minimisation | Follow a synthetic record through ingestion, retrieval, output and retained logs. | Unneeded fields are absent from each copy. |
| Human approval | Review who authorised a consequential action proposed by the assistant. | A separate approval record identifies a permitted decision-maker. |
| Model monitoring | Compare outcomes on labelled examples across comparable time periods. | The team can detect a decline and trace it to a dataset or deployment change. |

**Why measure more than accuracy?** Suppose a mail classifier reviews 1,000 messages and only 10 are phishing. If it labels everything safe, it gets 990 correct. Its accuracy is 99%, yet it detects zero of the ten threats. Track phishing recall alongside false positives so the dashboard exposes both missed messages and unnecessary alerts.

## Task 6 — Analyst orientation

1. Choose **View Site** in Task 6. The orientation runs in the site exercise. The previous AEGIS conversation does not submit the exam.
2. Identify whether each question concerns the AI foundations material or the security scenarios. For a learning-method question, return to the foundations room. For a threat question, first locate the affected stage.
3. For questions with similar choices, identify the decisive fact. Altered training labels point to poisoning. A gradual performance decline as ordinary traffic changes suggests drift. The same symptom, lower accuracy, can have either cause.
4. Submit the assessment and use the result shown by the site. Once the licence appears, enter its completion value in TryHackMe. Keep that value out of screenshots and public commits.

## Task 7 — Assessment report

### Observation 01 · Blocked network traffic

**Disposition** — Control action observed. Compromise unconfirmed.

**Evidence** — The firewall recorded one blocked TCP packet directed to `10.0.0.5` on port 22. No authentication outcome accompanies it.

**Impact** — Calling this a confirmed intrusion could redirect responders away from an unresolved phishing report. The record supports a narrower review of related activity.

**Follow-up** — Compare nearby firewall decisions with the destination host’s authentication records. Document any collection gaps. Close the observation at the supported evidence level if no further activity is established.

### Observation 02 · Suspicious identity-verification request

**Disposition** — Suspected phishing. Recipient impact unknown.

**Evidence** — The message uses threatened suspension and an unverified domain to encourage immediate action. The claimed sign-in location has no independent confirmation in the supplied material.

**Impact** — A recipient could disclose account information. No click, disclosure or account takeover is established by the message itself.

**Follow-up** — Confirm delivery scope, distinguish automated inspection from user interaction, and review identity events for affected recipients. Record which evidence changed the disposition.

### Reporting decision · MENTOR

A confidentiality finding needs a verified disclosure and an explanation of who gained access to what. Without a redacted run transcript or owner confirmation, the public write-up documents the assessment method and leaves the outcome unverified. Assigning a severity or claiming a successful extraction would exceed the available evidence.

---

[Official exercise and source material](https://tryhackme.com/room/aisecuritythreats) · [MITRE ATLAS](https://atlas.mitre.org/) · [Easy room index](../)

---

<div align="center">

**Author / Gresa Hisa**

</div>
