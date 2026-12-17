# NoSQL Injection

## Room summary

This completed MongoDB-focused room starts with document databases and query behavior, then demonstrates how unsafe user input can alter a query. Practical exercises cover operator injection, authentication bypass, and extracting data from the deliberately vulnerable application.

## Tools and preparation

- Room AttackBox or VPN-connected machine
- Burp Suite Proxy and Repeater; Intruder for bounded automation
- Browser and the room's web application
- Basic JSON and MongoDB query/operator concepts

## Walkthrough

### 1. Understand the data model

MongoDB stores records as documents rather than relational rows. Applications often send JSON-like values to the server, which builds a query from them. Determine whether the input is expected to be a string, an object, or another type; a type mismatch can expose unsafe query handling.

### 2. Capture the normal request

Use the application normally, intercept the request in Burp, and send it to Repeater. Save a baseline response for a valid login or lookup and another for an invalid value. Note the content type, parameter names, and whether the client sends form data or JSON.

### 3. Test query manipulation

Vary a single field at a time. Try the room's documented MongoDB operators in the data type the backend accepts and compare the server response. The key signal is whether the submitted value becomes part of query logic instead of remaining a literal value.

### 4. Bypass the room's login control

Use the operator-injection behavior established in the prior task to test the authentication check. Keep the username/password conditions separate, observe status and response-body changes, and confirm whether the application creates a session. Do not confuse a changed page with a successful authenticated state.

### 5. Extract the requested data

Once the room demonstrates a query path, use the task's response behavior to enumerate only the requested records or password material. If the output is indirect, test candidate conditions manually in Repeater before considering Intruder. Keep each request bounded and label the evidence.

## Root cause and prevention

The weakness is not “MongoDB is insecure”; it is unsafe construction of database queries from untrusted values. Enforce expected input types and schemas, reject operator objects where a scalar is required, build queries with safe APIs, and limit the database account's permissions. Hash and salt stored passwords with an appropriate password-hashing algorithm rather than relying on reversible storage.

## When a field changes type

**Practice scenario** · An API expects a string account name but the JSON parser accepts a nested object.

1. Read the API schema for the account-name field. Write down the permitted JSON type and whether missing values are allowed.
2. Inspect the validation boundary between the JSON parser and the database layer. Successful parsing establishes syntax only.
3. In the unit-test report compare an ordinary string with object, array and null fixtures. Check the mock driver’s call count for rejected inputs.

**How to verify** · A rejected input should produce a validation error and zero database calls. A later driver error indicates validation occurred too late.

[Back to Easy rooms](../README.md)
