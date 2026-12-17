# Confidential

**Completed · Easy · Digital forensics**  
[TryHackMe room](https://tryhackme.com/room/confidential) · [Easy rooms](../README.md)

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

```bash
out=$(mktemp -d)
pdfimages -png Repdf.pdf "$out/image"
ls -lh "$out"
```

Inspect the PNG files locally. Compare the region beneath the visible cover with the same region in the PDF viewer. Look for continuous rows of black and white squares across that boundary. Check the three large corner markers to orient the code.

Using a fresh output directory prevents an earlier extraction from being mistaken for evidence from this file. Rendering the whole page to PNG would reproduce the visible cover.

## 4. Decode locally and check the result

If ZBar is available, read the PNGs directly in the lab.

```bash
zbarimg "$out"/image-*.png
sha256sum Repdf.pdf
```

Match the final digest to the original. If several files contain symbols, run the decoder on each candidate separately to identify the source. Treat the decoded content as text and keep the room answer private. There is no need to upload the document to an online QR reader.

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
