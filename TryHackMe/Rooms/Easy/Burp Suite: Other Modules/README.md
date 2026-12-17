# Burp Suite: Other Modules

## Room objective
This completed room surveys Burp Suite modules beyond the core Proxy/Repeater loop and shows how specialized features support authorized web testing.

## Workflow
1. **Scope the target.** Add only the lab host to Burp's target scope. This reduces accidental requests to unrelated domains.
2. **Choose a module for a question.** Review the module's purpose and required inputs before running it. A scanner, decoder, comparer, or sequencer answers different questions.
3. **Use Decoder for transformations.** Decode or encode a captured value only after identifying its representation. Keep the original value and avoid treating encoding as encryption.
4. **Use Comparer for controlled differences.** Compare two responses or values to locate meaningful changes. Ensure the requests differ in only the intended variable.
5. **Use Sequencer or scanner features as directed.** Interpret results as evidence requiring validation; automated findings may be false positives and scans can generate load.
6. **Save and explain output.** Record the target, configuration, selected feature, and relevant finding. Do not include session tokens or secrets in a shared report.

## Practical note
Burp modules work best when paired with a clear hypothesis. Capture and understand the baseline request first, then use the tool to answer a specific question.

## Choose the right Burp feature
Use Decoder for known encoding transformations, Comparer to isolate differences between two responses, and Sequencer to assess randomness of session tokens where the room provides samples. Read scanner findings as leads and validate them in Repeater. Keep the target in scope and limit automated requests. For each module, record input, settings, output, and what conclusion it supports; do not report tool output without reproducing the behavior.

## Practical analysis workflow

Run the room's enumeration steps first and record the exposed services and versions. For each candidate weakness, connect the observed service to the room's stated vulnerability, verify prerequisites, and keep the exploit directed at the assigned machine. Capture the proof of initial access separately from proof of elevated access; they answer different questions.

Use the minimum commands needed to establish impact. Record the account context, relevant process or file evidence, and the cleanup or reset state. In a defensive summary, include the root cause, the vulnerable configuration, patch or mitigation, and a way to validate the fix without repeating the exploit.
