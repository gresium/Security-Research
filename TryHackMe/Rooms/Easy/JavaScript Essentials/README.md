# JavaScript Essentials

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

## Practical analysis workflow

Reproduce each task in a small script or console expression and inspect both the value and its type. Trace input through the relevant statements, noting where coercion, scope, control flow, or a function call changes the result. For debugging, reduce the example to the smallest failing case, add a print or debugger breakpoint, and rerun it.

When you write a fix, explain the underlying rule instead of only recording the final output. Test a normal input, a boundary value, and an invalid input. Keep secrets and environment-specific paths out of committed examples, and make sure snippets are clearly marked as illustrative when the room's exact answer depends on its provided files.
