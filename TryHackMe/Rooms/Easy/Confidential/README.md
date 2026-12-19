# Confidential

[Easy rooms](../) · [TryHackMe room](https://tryhackme.com/room/confidential) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Did redaction actually remove the QR code?**

## Evidence review

1. Compare the page shown by a PDF renderer with the image objects listed by pdfimages. A rectangle can cover an image without changing its stored pixels.
2. Match the extracted image to the correct page using its number, size and visual landmarks. Compare the exact region beneath the cover. QR error correction can sometimes decode a damaged symbol, so decoding alone is weaker evidence.

**Completed · Easy · Digital forensics**  
[TryHackMe room](https://tryhackme.com/room/confidential) · [Easy rooms](../)

## Investigation question

The PDF shows a QR code partly covered by a redaction. Did the author remove the underlying pixels or simply cover them when drawing the page?

A PDF viewer combines objects in drawing order. If the document places an opaque shape over an intact image, a screenshot captures the obstruction. An image extractor can still read the original embedded object. That distinction explains why scanning the visible page can fail even when the PDF contains a perfectly readable QR code.

## 1. Preserve the original

Work in the room's directory containing `Repdf.pdf`. Linux filenames are case-sensitive. If the name differs, check the directory listing first.

```bash
ls -l
file Repdf.pdf
sha256sum Repdf.pdf
pdfinfo Repdf.pdf
```

Record the digest and page count. The digest identifies the exact input for comparison later. Metadata can provide context, but a producer name alone cannot establish how the redaction was applied.

## 2. Inventory the embedded images

```bash
pdfimages -list Repdf.pdf
```

| Column | What to look for |
| --- | --- |
| page / num | Which page contains the object and its position in the image list |
| type | Whether the entry represents an image, a mask or a transparency mask |
| width / height | Pixel dimensions. A roughly square image is a candidate, though the code could be part of a larger image |
| object ID | A reference for identifying the same PDF object across pages |

A vector rectangle need not appear in this list. Seeing only one image is therefore compatible with a page that displays both a QR code and an obstruction.

## 3. Compare the stored image with the page

Keep the same terminal open for all three commands. The shell variable `out` holds the temporary directory name. If you open another terminal, that variable will be empty.

1. **Create a clean destination.** Run `out=$(mktemp -d)` and then `printf '%s\n' "$out"`. You should see a new directory path. If it is blank, stop and check the error from mktemp. A fresh folder keeps previous extraction results out of this comparison.
2. **Extract the stored images.** Run `pdfimages -png Repdf.pdf "$out/image"`. The last argument is a filename prefix. The tool adds a sequence number and extension, so you might see a file named `image-000.png`. It reads individual image objects without drawing the rest of the page on top.
3. **Identify the right object.** Run `ls -lh "$out"` and compare the numbered files with the earlier inventory. Look for the QR corner markers. A mostly blank file could be a mask, and the first numbered file could be a logo.
4. **Compare the covered area.** Open the PDF and the candidate PNG side by side. Orient them using the three large corner markers. Compare the squares inside the exact region covered in the PDF. A complete pattern there is direct evidence that those pixels survived in the stored object.

## 4. Decode locally and check the result

If ZBar is available, read the PNGs directly in the lab.

```bash
zbarimg "$out"/image-*.png
sha256sum Repdf.pdf
```

Read the line beginning with `QR-Code:`. The characters after that prefix are the decoded data. If ZBar reports zero symbols, open the extracted PNG and check the border and corner markers before retrying. If the shell reports that it cannot find the file, run `printf '%s\n' "$out"` and confirm the folder still exists.

Compare the hexadecimal digest with the value recorded in step 1. Matching digests show that extracting the images did not change the PDF. If several files contain symbols, run the decoder on each candidate separately to identify the source. Treat the decoded content as text and keep the room answer private. There is no need to upload the document to an online QR reader.

## Troubleshooting

| Observation | Interpretation and next check |
| --- | --- |
| The screenshot fails to scan | Check the embedded image before changing contrast or trying alternate decoders. |
| An extracted PNG looks blank | Compare its type with the inventory. A mask may contain little visible detail on its own. |
| The code looks intact but fails to decode | Check the white border around the code. A tight crop can remove the quiet zone a reader needs. |
| Every image contains the obstruction | The cover may already be part of the pixels. Extraction alone cannot reconstruct missing pixels. |
| There are no image entries | The page may use vector drawing commands. An empty image inventory cannot establish that the page is blank. |

## Practice scenario · Redaction or steganography?

A reviewer receives a PDF and a screenshot of the same page. The screenshot shows a covered QR code. A PNG extracted from the PDF contains a complete code and decodes locally.

**Conclusion.** The PDF retained readable content beneath a visual cover. Ordinary PDF drawing order explains the observation without assuming a hidden message in pixel bits. A successful scan by itself would be weaker evidence because QR error correction can compensate for some damage.

**How to verify.** Compare the actual pixels in the covered region, record the page and image object ID, and retain a private copy of the evidence. The screenshot alone cannot establish which objects the original PDF retained.

## Preventing the disclosure

Apply a PDF redaction operation that removes the underlying content. Save a separate sanitised copy and reopen that exact file. Repeat text extraction and image inspection, then review annotations and attachments. A visual check alone would have missed the issue demonstrated here.

## Assessment

> **Potential impact** · Information thought to be removed remains recoverable from the distributed file.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Apply true content redaction and sanitise embedded material, annotations and attachments. |

## Retest

Inspect a clean exported copy using both visual rendering and object extraction. The original covered pixels must no longer exist in distributed objects.

[Back to Easy rooms](../)

---

<div align="center">

**Author / Gresa Hisa**

</div>
