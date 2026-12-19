# JavaScript Essentials

[Easy rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Why does adding five produce 105?**

## Evidence review

1. Read the field value in the console and inspect typeof before arithmetic. Browser form values often enter JavaScript as text even if they look numeric.
2. Trace validation, conversion and calculation separately. Check for empty text before numeric conversion because an empty string becomes zero. Confirm the converted result is finite.

## A total that reads 105

> **Illustrative evidence** · A form supplies the string '10' and the code adds 5.

1. In a local JavaScript console set `const value = '10'` and inspect `typeof value`. Quotation marks make this a string.
2. Compare `value + 5` with `Number(value) + 5`. The operator sees different operand types even though the visible digits are unchanged.
3. Check `Number('')` and `Number('abc')`. Reject blank text before converting and check Number.isFinite afterwards.

**Interpretation** — The first pair produces '105' and 15. Blank input becomes zero while invalid letters produce NaN. Treating both as zero would hide invalid input.

## Assessment

> **Potential impact** · Implicit conversion can silently corrupt an invoice or score.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Define permitted numeric syntax and range on both client and server. Reject incomplete values explicitly. |

## Retest

Compare 10, zero, blank input and invalid text. Only valid numeric entries should reach the calculation.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

## Room objective
This completed room introduces JavaScript's role in browser-side interactivity and the language features used in web applications. It also builds security awareness around client-side state and user-controlled data.

## Walkthrough
1. **Inspect the page script.** Use browser developer tools to find inline and external JavaScript, identify event handlers, and connect code to visible page behavior.
2. **Practice values and types.** Work through variables, strings, numbers, arrays, objects, and type conversion. Note that loosely typed comparisons can behave differently from strict comparisons.
3. **Follow control flow.** Read conditionals, loops, and functions. Trace inputs and outputs by following the call sequence instead of guessing from function names.
4. **Understand the DOM.** JavaScript can read and modify page elements. Identify which values are sourced from the URL, form, storage, or server response.
5. **Use the console safely.** Run the room's expressions and inspect return values. Avoid pasting unknown scripts into a real browser session.
6. **Apply the security lens.** Client-side checks can be modified or bypassed; enforce important rules server-side. Treat data inserted into HTML as untrusted and use safe DOM APIs to reduce XSS risk.

## Notes
Capture short code fragments and explain each operation. Separate a browser-side behavior from server-side validation or database changes.

## Trace values from input to DOM
In the browser console, inspect the value's type and source before testing it. Follow event listeners from user action into functions, then identify where the result updates the DOM. Compare safe text insertion with HTML interpretation; inserting untrusted strings as markup can create XSS. Validate that important decisions are repeated server-side because a user can modify JavaScript in their own browser. Use the room's browser tools and avoid executing unknown code from the page.

</details>

[Back to Easy rooms](../)

---

<div align="center">

**Author / Gresa Hisa**

</div>
