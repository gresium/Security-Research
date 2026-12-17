# Active Directory Basics

**Difficulty:** Medium
**Platform:** TryHackMe
**Official room:** Active Directory Basics

## Overview

This beginner-friendly room introduces Windows domains and Active Directory. Its tasks cover the directory service, user and computer management, Group Policy, authentication, forests, and trusts.

## Tools and prerequisites

- Familiarity with Windows navigation is helpful.
- Use the Windows lab environment and any provided management console or commands.
- No domain changes are needed to answer the theory and identification tasks.

## Task-by-task study guide

1. **Introduction:** review the room objectives and vocabulary.
2. **Windows Domains:** distinguish a standalone workgroup from a domain managed centrally by a domain controller. Note the role of DNS in locating domain services.
3. **Active Directory:** identify AD DS as the directory service and understand that it stores objects such as users, computers, groups, and shared resources.
4. **Managing Users in AD:** distinguish user accounts from groups; use group membership to reason about access and administration.
5. **Managing Computers in AD:** understand domain-joined computer accounts and how centralized management differs from local accounts.
6. **Group Policies:** identify Group Policy Objects as a way to centrally configure users and computers. Trace the scope where a policy applies rather than assuming every setting applies everywhere.
7. **Authentication Methods:** compare Kerberos and NTLM at a high level; separate authentication (identity verification) from authorization (permissions).
8. **Trees, Forests and Trusts:** understand how domains relate within a tree and forest, and how trust relationships can allow authentication across domain boundaries.
9. **Conclusion:** review the relationships among domain, domain controller, directory objects, groups, policies, authentication, and trusts.

## Notes for answering

For each question, identify whether it asks for a directory object, a management boundary, a policy mechanism, or an authentication protocol. Avoid treating an OU as a security group or confusing a domain with a forest.

## Why direct membership looks empty

**Practice scenario** · A user can read a share despite being absent from its access group’s direct member list.

1. Start with the user’s direct groups. Trace each parent membership until reaching the group named on the resource. Preserve the intermediate names to explain inherited access.
2. Compare the share permission with the NTFS effective access result for that user. A remote operation must satisfy both layers.
3. Check whether group membership changed after the current logon token was issued. Review a fresh access decision after normal policy propagation.

**How to verify** · No direct membership can coexist with legitimate nested access. If the two permission layers disagree, record which one limits the requested operation.

[Back to Medium rooms](../README.md)
