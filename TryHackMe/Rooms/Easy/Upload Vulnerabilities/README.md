# Upload Vulnerabilities

**Difficulty:** Easy  
**Platform:** TryHackMe

## What the room teaches

web upload validation and safe handling. Explores risks in file-upload features, including unsafe file types and insufficient validation. It covers how upload controls can be tested and what protections reduce the risk.


## Tools and how to use them

browser, Burp Suite, room's upload form.

## Room workflow

1. Open the upload feature and capture a normal allowed-file request. Record extension, MIME type, filename, size, and server response.\n2. Use only the benign test files supplied or requested in the room to check client-side versus server-side validation.\n3. Modify one property at a time in Burp (filename, content type, or extension) as the task directs; verify where the uploaded file is stored and whether it is served or executed.\n4. Confirm impact only with the room's harmless proof; do not upload malware or target other systems.\n5. Record the validation gap and evidence.\n6. Defenses: allowlisted types, content/signature checks, random storage names outside webroot, size limits, and no execution permission.

## Notes to keep

Record each task number, command/action, and supporting evidence. Use only the room's supplied targets, files, and accounts.

## Reference

[Search for the official TryHackMe room page](https://www.google.com/search?q=site%3Atryhackme.com%2Froom%20%22Upload%20Vulnerabilities%22)
