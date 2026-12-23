# TryHackMe · Advent of Cyber 2026 · Day 17
## Digital Forensics — Operation Blackout

I recovered a JPEG from an extensionless file, checked its capture time and coordinates, then read the orders stored in an embedded ZIP archive.

The investigation followed three leads. The visible picture gave the operation name, the embedded metadata supplied the time and location, and a second file structure inside the JPEG led to the control server address.

The recorded results below come from the lab session. Sections marked **Verification** give additional checks you can run against your own copy.

### 1. Locate the evidence

Open a terminal in the Ubuntu lab and list the Desktop contents. The filename doesn't contain the word “evidence”, so searching for that word would miss it.

```bash
cd ~/Desktop
ls -la
```

**Result** — I found `grid_dump` with no file extension. Run the remaining commands from this directory.

**Verification — check the working directory and preserve a baseline**

```bash
pwd
ls -l -- grid_dump
stat -c '%n | %s bytes' grid_dump
sha256sum grid_dump
```

The prompt `ubuntu@tryhackme:~/Desktop$` means relative paths resolve under `/home/ubuntu/Desktop`. If the file is missing, search by its actual name.

```bash
find "$HOME" -type f -name 'grid_dump' 2>/dev/null
```

The search includes subdirectories and suppresses error messages. Change into the directory containing the result before continuing. Record the original SHA-256 digest before editing. Repeating the hash on `grid_dump` at the end should produce the same value. The repaired copy should have a different digest because its header changed.

### 2. Identify the file format

Use `file` to check whether Linux recognises the contents.

```bash
file grid_dump
```

**Result**

```text
grid_dump: data
```

The generic label left the format unresolved. I checked the header next.

A filename extension gives the desktop a hint about which application to launch. The `file` utility also examines bytes at known positions. Renaming the file to `.jpg` would leave those bytes untouched. The next question was whether the expected JPEG structure survived beyond the first few bytes.

### 3. Locate the header

```bash
hexedit grid_dump
```

Read the offset in the left column, the hexadecimal bytes in the middle and printable characters on the right. Exit without saving. To display just the first 32 bytes, run the following command in the shell.

```bash
xxd -g 1 -l 32 grid_dump
```

**Result** — My editor was at offset `0x176F0`, 16% into the file. The header starts at `0x00`. The lab confirmed JPEG as the format. The original three damaged byte values weren't recorded.

**How to read the first row**

`-g 1` groups the output into individual bytes and `-l 32` limits the display to 32 bytes. The first row starts at offset zero. Count from the left to find each byte.

| Offset | Expected meaning after repair |
| --- | --- |
| `0x00` | `FF`, the first byte of the start-of-image marker |
| `0x01` | `D8`, completing that marker |
| `0x02` | `FF`, the prefix of the next marker |
| `0x03` | Existing marker code, preserved during repair |

Common clues farther along the row include `JFIF` or `Exif` in the printable column. Either can support a JPEG identification. Their absence alone doesn't rule it out. The three-byte repair assumes the original bytes were overwritten in place. Missing bytes would shift the remaining structure and require a different repair.

### 4. Repair the JPEG on a copy

Copy the evidence first. Continue only if the copy succeeds.

```bash
cp grid_dump restored.jpg
printf '\xff\xd8\xff' | dd of=restored.jpg bs=1 count=3 conv=notrunc
```

`printf` emits three raw bytes. `FF D8` marks the start of a JPEG and the third `FF` begins the next marker. With one-byte blocks and a count of three, `dd` replaces offsets 0–2. The `conv=notrunc` option preserves the remaining file contents.

**Result** — The repaired copy was saved as `restored.jpg`. The original `grid_dump` remained unchanged.

**Troubleshooting** — My first paste added `^[[200~` before `cp` and a trailing `~` after `notrunc`. The copy failed and `dd` rejected the conversion option. I typed each command manually, starting again with the copy.

**Why the write is limited to three bytes**

| Command element | Effect on the evidence |
| --- | --- |
| `cp grid_dump restored.jpg` | Creates the working copy. Repeating it replaces any earlier repair to that copy. |
| `printf` with hexadecimal escapes | Sends binary values to the pipe without adding a newline. Typing the characters `FF D8 FF` into the file would write text. |
| `of=restored.jpg` | Directs the write to the copy. The default starting offset is zero. |
| `bs=1 count=3` | Writes at most three one-byte blocks. |
| `conv=notrunc` | Keeps the existing bytes after the write. This preserves the picture, metadata and appended archive. |

If `dd` reports three bytes copied, that confirms the write length. It cannot tell whether the JPEG is valid. Check the size and contents next.

### 5. Check the repair and read the operation name

```bash
xxd -g 1 -l 3 restored.jpg
file restored.jpg
cmp -i 3 grid_dump restored.jpg
xdg-open restored.jpg
```

The first two checks should show `ff d8 ff` and JPEG image data. The comparison skips the first three bytes of both files. If the remaining bytes match, `cmp` exits silently. Opening the file tests whether the viewer can decode it.

**Result** — The viewer opened a 1200 × 924 JPEG showing a power station. The red text along the bottom read `OPERATION-BLACKOUT`.

**Verification — distinguish a correct header from a complete recovery**

```bash
stat -c '%n %s' grid_dump restored.jpg
cmp -i 3 grid_dump restored.jpg
echo "$?"
```

Both sizes should match. Run `echo "$?"` immediately after `cmp` to read its exit status. A value of `0` means all bytes after the first three match, `1` indicates a difference and `2` indicates a comparison error.

If the copy is only three bytes long, recreate it from the original before repeating the repair. If it has the correct size but the viewer fails, inspect the first row of both files and check whether the marker code at offset three changed. A viewer can also display a valid picture while ignoring data after the image ends. That explains why the investigation continues after the picture opens.

### 6. Read the capture time and GPS position

Query the embedded capture timestamp because copying and repairing the file can change filesystem timestamps. The coordinate format requests six decimal places.

```bash
exiftool -DateTimeOriginal -GPSPosition -c "%.6f" restored.jpg
```

**Result**

```text
Date/Time Original : 2026:12:15 03:47:22
GPS Position       : 51.507400 N, 0.127800 W
```

The output gave no time zone, so I kept the recorded time unchanged.

**Verification — distinguish the capture time from filesystem dates**

```bash
exiftool -a -G1 -s -DateTimeOriginal -OffsetTimeOriginal -CreateDate -ModifyDate -FileModifyDate restored.jpg
```

`-a` keeps duplicate tags, `-G1` shows their metadata groups and `-s` displays their short names. Match the question about when the photo was taken to `DateTimeOriginal`. The filesystem modification time can reflect the repair. If the optional offset tag is absent, leave the time zone unspecified. The coordinates alone cannot establish the camera clock setting.

### 7. Identify the city

Request numeric coordinates with `-n`. This applies the negative sign to west longitude automatically.

```bash
exiftool -n -GPSLatitude -GPSLongitude restored.jpg
```

**Result**

```text
GPS Latitude  : 51.5074
GPS Longitude : -0.1278
```

Enter `51.5074, -0.1278` into a map search, latitude first. The coordinates point to **London, United Kingdom**.

**Coordinate check**

The first value, `51.507400 N`, stays positive. The second, `0.127800 W`, becomes `-0.127800`. Dropping trailing zeros leaves the same location. With numeric output, the minus sign is already present. Applying it twice would move the point east of the prime meridian.

The location answers the lab question about the GPS point. A location tag on an illustration cannot independently establish where its creator was physically present.

### 8. Check for embedded files

Review the last 30 printable sequences for filenames or readable text. Then use Binwalk to identify file signatures and their offsets.

```bash
strings restored.jpg | tail -n 30
binwalk restored.jpg
```

**Result** — Binwalk identified a **ZIP** archive containing `orders.txt`. The end-of-archive record appeared at decimal offset `600837` (`0x92B05`). The room asked for the container format, so the answer was `ZIP`.

**How to interpret the evidence**

`strings` displays printable sequences. Compressed data can produce accidental text, so a readable filename is a lead. A ZIP can store a filename twice, once in the local file header and again in the central directory. Seeing it twice doesn't establish that there are two files.

```bash
strings -a -t d restored.jpg | grep -F 'orders.txt'
```

This optional check prints decimal offsets for matching printable sequences. The offsets refer to the start of each sequence, which may include characters before the filename. Use Binwalk's signature offsets for the archive boundaries.

A JPEG signature at zero describes the outer file. A TIFF signature near the beginning can belong to EXIF metadata. The ZIP entry and its end record are the relevant pair here. The end record marks the archive directory's closing structure, so using `600837` as the ZIP start would skip the note.

### 9. Verify the archive contents

Use a lowercase L to list the archive without extracting files.

```bash
unzip -l restored.jpg
```

**Result**

```text
Archive:  restored.jpg
warning [restored.jpg]:  600587 extra bytes at beginning or within zipfile
  (attempting to process anyway)
  Length      Date    Time    Name
      75  2026-07-20 09:48   orders.txt
```

The extra bytes are consistent with JPEG data preceding the ZIP. The listing confirmed one 75-byte entry. Its archive timestamp is separate from the JPEG capture time.

**Verification — reconcile the offsets**

The ZIP listing and Binwalk output give two independent places to check. Inspect four bytes at each offset without writing to the evidence.

```bash
xxd -g 1 -s 600587 -l 4 restored.jpg
xxd -g 1 -s 600837 -l 4 restored.jpg
```

| Decimal offset | Expected bytes | Interpretation |
| --- | --- | --- |
| `600587` | `50 4b 03 04` | Candidate first ZIP file header, inferred from the warning |
| `600837` | `50 4b 05 06` | End-of-central-directory signature reported by Binwalk |

The difference is 250 bytes. Binwalk reported a 22-byte footer, so the archive spans 272 bytes if the candidate start is confirmed. The 75-byte value in the listing describes the uncompressed contents of `orders.txt`. ZIP headers and directory records also occupy space.

The archive entry shows 20 July 2026 at 09:48, earlier than the JPEG capture tag of 15 December 2026. The two values refer to different objects. Neither field establishes when someone combined the archive and picture.

### 10. Read the recovered orders

My first attempt, `cat notes.txt`, returned `No such file or directory`. The listing showed the name `orders.txt`, and listing the archive hadn't created a file on the Desktop. Use `-p` to print that entry directly.

```bash
unzip -p restored.jpg orders.txt
```

If prompted, enter the lab archive password in the terminal.

**Result** — The recovered orders identified `10.10.13.37` as the GET Bandits’ control server.

**Reading the result**

The `-p` option sends the selected entry to standard output. This lets you read the note without creating a second file. If the prompt appears directly after the final line, the note may lack a trailing newline. Run `printf '\n'` to move the prompt onto a fresh line.

| Symptom | What to check |
| --- | --- |
| `No such file or directory` from `cat` | Check the working directory and whether the entry was actually extracted. |
| `filename not matched` from `unzip` | Repeat the listing and copy the complete entry name, including case and any directory prefix. |
| Warning about extra bytes | Compare the reported offset with the ZIP header. Confirm that the entry is listed before continuing. |
| Missing end-of-central-directory signature | Check that the repaired copy is full length and that the comparison after byte three succeeds. |

## Findings

| Question | Recorded result | Evidence |
| --- | --- | --- |
| Initial identification | `data` | File type check on the original |
| Recovered format | JPEG, 1200 × 924 | Image viewer |
| Restored bytes | `FF D8 FF` | Header repair |
| Operation | `OPERATION-BLACKOUT` | Red lettering along the lower edge |
| Capture time | `2026:12:15 03:47:22` | EXIF DateTimeOriginal |
| GPS location | London, `51.5074, -0.1278` | Signed coordinates from ExifTool |
| Embedded archive | ZIP containing `orders.txt`, 75 bytes uncompressed | Binwalk and archive listing |
| GET Bandits’ control server | `10.10.13.37` | Recovered orders |

The lab machine address identifies the Ubuntu environment. The control server address comes from the recovered note. Keeping those sources separate prevents the VM address from being reported as a finding.

---

<div align="center">

**Author | Gresa Hisa**

</div>
