# Day 13 — YARA mean one!

**Room:** YARA mean one!  
**Focus:** YARA  
**Status:** Completed

---

## Objective

I completed the room's practical investigation and recorded both the steps I followed and the evidence that answered the questions. The notes below describe the lab workflow so I can repeat the reasoning later, not just copy a result.

## Walkthrough

I wrote a YARA rule with a string condition for the marker `TBFC:`, then recursively scanned the supplied Easter directory. The structure was:

```yara
rule TBFC_yara_rule {
  strings:
    $marker = "TBFC:"
  condition:
    any of them
}
```

I ran it against the directory and counted the matching images. To narrow the rule to a specific format, I used a regular expression that required one or more ASCII letters or digits after the marker:

```yara
$marker = /TBFC:[A-Za-z0-9]+/
```

Finally, I reran the rule with string output enabled so I could inspect the matched content and read McSkidy's message. This showed how YARA conditions can match literal strings or patterns, and why the condition determines how broad a rule is.

## Answers and findings

- - Images containing TBFC: 5
- - Regex: `/TBFC:[A-Za-z0-9]+/`
- - McSkidy's message: `Find me in HopSec Island`

## What I learned

YARA is easier to investigate when I connect each result to the evidence that produced it. I recorded the relevant command or UI location, checked the result in the lab, and kept assumptions separate from observations. Values that are room-only passwords or temporary credentials are omitted from this public write-up.

---

<div align="center">

**Author / Gresa Hisa**

</div>
