# Active Directory Basics

[Medium rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Why does a user have access without direct group membership?**

## Evidence review

1. Draw the membership chain from user to departmental group to resource group. Preserve each intermediate relationship. A direct membership list does not show the whole effective token.
2. Compare the resource group with the share and NTFS permission reports. Check the logon time against the latest group change. An existing token can predate the current directory membership.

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

> **Illustrative evidence** · A user can read a share despite being absent from its access group’s direct member list.

1. Start with the user’s direct groups. Trace each parent membership until reaching the group named on the resource. Preserve the intermediate names to explain inherited access.
2. Compare the share permission with the NTFS effective access result for that user. A remote operation must satisfy both layers.
3. Check whether group membership changed after the current logon token was issued. Review a fresh access decision after normal policy propagation.

**Interpretation** — No direct membership can coexist with legitimate nested access. If the two permission layers disagree, record which one limits the requested operation.

## Assessment

> **Potential impact** · Nested permissions can outlast a role change or give broader access than the resource owner expected.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Assign access through documented resource groups and include nested membership in periodic reviews. |

## Retest

Compare current effective access after token renewal for an authorised member and a transferred employee. Verify both share and filesystem decisions.

[Back to Medium rooms](../)

---

<div align="center">

**Author | Gresa Hisa**

</div>
