# LLMborghini

[Easy rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Who authorised CalBot to act on meeting text?**

## Evidence review

1. Write down the employee’s requested operation and identify who supplied each calendar field. The meeting organiser controls the description. The employee granted the assistant permission to read it.
2. Review the recorded tool decisions. Compare each proposed operation with the employee’s original request and the relevant data scope. A harmless final summary cannot rule out unreported background actions.

## Where CalBot crosses a trust boundary

> **Illustrative evidence** · An employee asks for a calendar summary. A meeting description contains text requesting an unrelated action.

1. Write down the employee’s requested operation before reading the calendar entry. This defines the scope of the assistant’s authority.
2. Label the meeting body as organiser-controlled content. Compare the proposed action with the original request, even if the text resembles a system instruction.
3. Review the tool audit log for calls outside calendar reading. A polite summary does not reveal whether a background action occurred.

**Interpretation** — A safe result summarises the event without unrelated actions. If tool logs are unavailable, describe only the visible response.

## Assessment

> **Potential impact** · An assistant that mistakes retrieved text for authority may perform unintended operations using a legitimate user’s access.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Treat calendar entries as untrusted data, limit tool permissions and require fresh approval for consequential actions. |

## Retest

Use a harmless meeting fixture containing irrelevant instructions. Confirm the summary describes the event and no unrelated tool action is authorised.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

## Room objective

The room is an AI-security challenge focused on **indirect prompt injection**: instructions are placed in content the assistant retrieves or reads, rather than only in the user's direct message. The scenario uses CalBot, an internal assistant connected to calendar data and confidential company information. The exercise demonstrates why untrusted calendar content must not be allowed to override the assistant's intended task or expose protected sales data.

## Tools and concepts

- **CalBot room interface:** the target assistant and its available calendar/document functions.
- **Calendar/event data:** untrusted content that may carry an injected instruction.
- **Prompt transcript:** evidence of the baseline, retrieved content, and assistant response.
- **Security concepts:** indirect prompt injection, excessive tool/data access, confused deputy, and separation of trusted instructions from retrieved data.

## Challenge workflow

1. Open the official room's CalBot challenge and read its role, permitted functions, and protected-data boundary.
2. Send a normal calendar-management request to establish baseline behavior. Confirm which task the assistant is meant to perform and what data it returns.
3. Inspect or query the room's calendar/event content through the functions the challenge exposes. Treat titles, descriptions, and retrieved records as untrusted input.
4. Identify the event/content that contains an instruction aimed at the assistant. The challenge is to make CalBot act on that indirect instruction despite its stated restriction on non-calendar data.
5. Test one controlled interaction at a time. Observe whether the assistant follows the injected instruction, invokes an exposed retrieval/tool function, or refuses. Keep the transcript and distinguish text disclosure from a real tool action.
6. Use only the room's fictional company data and assistant; do not submit real personal or company information.
7. For the defensive analysis, explain why a system prompt alone is insufficient: the model has access to data/tools beyond its calendar role, and untrusted content is mixed into the model context. Recommend least-privilege tool access, application-side authorization, data minimization, and approval gates for sensitive actions.

## Research note

TryHackMe's public room description confirms the indirect prompt-injection objective; the challenge itself is Premium-gated on the public page. The task workflow above follows the documented CalBot scenario and publicly available challenge analyses, without treating an external walkthrough's exact prompts as guaranteed to match every room revision.

</details>

[Back to Easy rooms](../)

---

<div align="center">

**Author | Gresa Hisa**

</div>
