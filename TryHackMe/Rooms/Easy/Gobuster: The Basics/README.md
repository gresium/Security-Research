# Gobuster: The Basics

**Difficulty:** Easy
**Platform:** TryHackMe
**Official room:** Gobuster: The Basics
**Estimated time:** 60 minutes

## Overview

This room introduces Gobuster as an enumeration tool. It covers its setup and wordlists, then applies directory/file, subdomain, and virtual-host enumeration to the authorized lab.

## Tools and environment

- **Gobuster** on the AttackBox.
- The room-provided web target and wordlist.
- **Browser** or **curl** to validate findings manually.

Start the lab target and copy its exact URL or domain. Do not substitute a public website.

## Task-by-task workflow

### 1. Introduction

Review the role of enumeration: send candidate names and compare responses to discover content or hostnames that are not linked from the landing page.

### 2. Environment and setup

Confirm Gobuster is available and locate the wordlist named by the room:

```bash
gobuster version
ls /usr/share/wordlists
```

A wordlist is a candidate list; the quality and relevance of its entries affect both scan time and results.

### 3. Gobuster introduction

Check the installed version and command help:

```bash
gobuster --help
gobuster dir --help
```

Gobuster has separate modes. Choose the mode to match the task rather than reusing directory syntax for DNS or virtual-host enumeration.

### 4. Directory and file enumeration

Use the room’s target and wordlist:

```bash
gobuster dir -u  -w <WORDLIST>
```

Add extensions only when the exercise asks, for example `-x php,txt`. Review status codes, response lengths, and redirects. A hit is a candidate: validate it in a browser or with:

```bash
curl -i
```

If many nonexistent paths return the same response, establish that baseline before deciding how to filter results.

### 5. Subdomain enumeration

Use the room’s domain and wordlist:

```bash
gobuster dns -d <DOMAIN> -w <WORDLIST>
```

Check that the lab’s DNS setup resolves the domain correctly. Record discovered names and validate them using the lab’s prescribed method.

### 6. Virtual-host enumeration

Test candidate Host headers against the room’s web server:

```bash
gobuster vhost -u  -w <WORDLIST>
```

Compare response codes and sizes with a random or known-invalid host if the task directs you to establish a baseline. A virtual host is selected by the HTTP Host header and may not have a separate DNS record.

### 7. Conclusion

Keep the mode, URL/domain, wordlist, options, and validated result for each answer. Use modest scan settings and remain within the assigned room scope.

## Counting redirects accurately

**Practice scenario** · A directory report shows many 301 responses leading to the same destination.

1. Read the saved report and separate each status code from its redirect destination. The original path and final page are different observations.
2. Group by Location and count unique destinations. A single canonical-host rule can generate hundreds of redirects.
3. Compare the largest group with the server’s configured redirect rules. Check whether the rule executes before application routing.

**How to verify** · Many redirects to one destination can reflect one policy. The number of distinct application routes remains unknown without routing evidence.

[Back to Easy rooms](../README.md)
