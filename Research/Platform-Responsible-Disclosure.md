# Responsible disclosure of two account security issues

During routine use of a platform, I independently discovered two issues affecting my own account. One involved changing my password. The other involved deleting my account. I observed both issues in a desktop browser and in the iOS app, reported them directly to the platform with screenshots, and later verified that both had been fixed.

## Findings at a glance

| Affected function | My severity assessment | OWASP Top 10 (2021) classification | Status |
| --- | --- | --- | --- |
| Password change | Critical | [A07 – Identification and Authentication Failures](https://owasp.org/Top10/A07_2021-Identification_and_Authentication_Failures/) | Patched |
| Account deletion | Critical | [A01 – Broken Access Control](https://owasp.org/Top10/A01_2021-Broken_Access_Control/) | Patched |

The severity ratings and classifications reflect my assessment. The impacts below describe potential consequences. I did not observe another person’s account being compromised or verify what data the platform retained.

## How I investigated

My first question was whether an issue with my device or app could explain what I was seeing. I checked for updates, restarted my devices and cleared the cache. These checks helped me assess whether an outdated app or temporary local state could account for the behaviour.

I then compared the same two account functions using a desktop browser and the iOS app on my iPhone. I kept the account the same throughout. That made it possible to compare the two interfaces without introducing differences between accounts.

| Function | Desktop browser | iOS app |
| --- | --- | --- |
| Change password | Issue reproduced after troubleshooting | Same issue reproduced |
| Delete account | Issue reproduced after troubleshooting | Same issue reproduced |

Seeing both problems across two clients made a fault confined to one app or browser less likely. I suspected a server-side cause. Since both clients used the same account, I could not rule out a condition specific to my account or determine how many other users were affected.

I tested manually and exclusively on my own account. I used no automation or brute-force methods and did not access anyone else’s data.

## Finding 1 — Password change

### What I observed

I expected to be able to replace my current password and rely on the previous password no longer being valid for future sign-ins. The behaviour I encountered left me unable to rely on that outcome. Switching between the desktop browser and the iOS app did not resolve the problem.

My report concerned the password change itself. I did not document whether the previous password still worked after a change or whether devices that were already signed in stayed connected. Those are separate questions, and the answers would affect the severity of the issue.

### Why it mattered

If an account owner suspected that someone else knew their password, they might have been unable to replace the compromised credential reliably. In that situation, someone who already had access could potentially have retained it, leaving the owner unable to regain exclusive control. I rated the potential impact as critical because someone trying to recover control of an account would face the same obstacle in both interfaces I tested. I did not establish that anyone else had access to my account.

## Finding 2 — Account deletion

### What I observed

I expected the platform to process my deletion request under its stated policy and make the status of that request clear. On both desktop web and iOS, I found that the deletion process could fail to complete as intended.

There are two separate outcomes here. The first is whether the account owner can complete a deletion request. The second is what happens to stored data after the platform receives it. My observations concerned the first. I had no visibility into the platform’s internal records.

### Why it mattered

A person trying to leave the platform could have been left with an account they intended to close. If the request failed, associated personal information could also have remained on the platform. I treated that as a serious privacy concern. I could not confirm that data was retained or establish a legal violation.

## Disclosure timeline

1. **Discovery.** I encountered both issues during routine use of my own account.
2. **Confirmation.** Both issues persisted after local troubleshooting. I reproduced each one in a desktop browser and the iOS app.
3. **Private report.** I submitted both findings directly to the platform with supporting screenshots before discussing them publicly.
4. **Verification.** I later checked both affected functions and confirmed that the issues had been fixed.

### What I verified after reporting

I marked both findings as patched based on my follow-up checks of the affected functions. That status reflects what I could verify through my own account. I cannot say what the platform changed internally, whether the two issues shared a cause or when the fixes reached every user.

## Recommendations for the platform

- **Password changes.** Clearly confirm whether the change succeeded. Explain separately what happens to devices that are already signed in so users know whether they need to take further action.
- **Account deletion.** Give users a clear status for each request, including whether it is pending, complete or unsuccessful. If a request fails, explain how to resolve it.
- **Consistency across clients.** Include both functions in routine release checks for web and iOS. Confirm that each interface reports the same outcome for the same account.

## Disclosure boundaries

I have omitted the platform’s identity, screenshots, account identifiers and technical reproduction steps from this write-up. I did not access, extract or compromise third-party data. I neither requested nor received compensation.

---

<div align="center">

**Author | Gresa Hisa**

</div>
