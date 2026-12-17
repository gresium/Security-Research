# Upload Vulnerabilities

## Room objective
This completed room examines risks in file-upload features, including weak extension/content checks, unsafe storage paths, and server-side execution. It practices analyzing the request and verifying the effect in a controlled application.

## Tools
Browser, Burp Suite Proxy/Repeater, file metadata tools such as `file`, and the room-provided test files.

## Walkthrough
1. **Map the feature.** Upload an ordinary allowed file and capture the request. Record multipart field names, filename, content type, size limits, and server response.
2. **Inspect server validation.** Determine whether the application checks extension, MIME type, file signature, content, and authorization. Client-side restrictions can be bypassed, so observe server behavior.
3. **Test the room's allowed variations.** Change one property at a time—filename, extension, content type, or file body—and compare acceptance/rejection. Use only the harmless test files supplied or created for the lab.
4. **Trace storage and retrieval.** Determine whether uploads are renamed, stored outside the web root, served as downloads, or executed by the server. Verify the path and behavior before claiming code execution.
5. **Assess impact.** Consider overwrite, stored XSS, path traversal, malware hosting, or server-side execution only when the observed behavior supports it.
6. **Recommend layered defenses.** Allowlist formats, inspect file signatures, generate server-side names, enforce size limits, store outside executable web paths, and serve with safe content-disposition headers.

## Evidence
Keep the original and modified request and the exact server response. Do not upload destructive files or test outside the room.

## Validate upload behavior
Capture a normal upload request, including multipart filename, content type, and body. Test the room's permitted variations one at a time and note server acceptance. Then locate how the app serves the file: inline display, download, or executable path. A renamed extension alone does not prove execution. Report the actual effect and recommend server-generated filenames, content/signature validation, storage outside web root, no-execute permissions, size limits, and authorization.

## A file with conflicting type signals

**Practice scenario** · An uploaded image has a .png name and image/png metadata but fails the image parser.

1. Compare the filename suffix, declared content type and parser result in separate columns. The first two values can originate from the same client.
2. Inspect the validation log for the first parser failure. Distinguish a truncated upload from an unsupported or mismatched format.
3. Follow the object ID through quarantine and publication records. A failed validation should prevent public availability.

**How to verify** · A parser error supports rejection, not a malware diagnosis. If publication occurred first, review the order of operations in the upload pipeline.

[Back to Easy rooms](../README.md)
