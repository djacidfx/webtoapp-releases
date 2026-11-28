# Security policy

## Reporting a vulnerability

**Please do not open a public issue, pull request or discussion for a security problem.**

Use GitHub's private reporting channel: go to the **Security** tab of this repository and choose **Report a vulnerability**
(<https://github.com/djacidfx/webtoapp-releases/security/advisories/new>). Only the maintainer and you can see the report.

**If the "Report a vulnerability" button is not shown** (private reporting not enabled for this repository): open a new issue using the *Security contact request* form, with **no technical details at all** - only that you have a security report. The maintainer will answer in that issue with a private channel. Never put details, proof-of-concept code or affected-system information in a public issue.

Please include: the Studio version and how you installed it, your operating system, what you observed, and the smallest steps that reproduce it.
Use disposable data. **Never send** signing keys or certificates, passwords, tokens, update keys, customer data or other people's private information.

## Supported versions

Security fixes are made for the **latest published release** only. If you run an older version, please update before reporting, or say that you could not.

## What to expect

- Acknowledgement of your report, normally within a few working days.
- A follow-up once the issue has been reproduced or assessed, and notice before any public disclosure.
- Credit in the release notes if you want it.

This is a small independent project; these are good-faith targets, not a contractual service level.

## Scope

In scope: the Studio application, the apps and packages it generates, the update mechanism, and the release artifacts published in this repository.
Out of scope: third-party websites you wrap, vulnerabilities in the operating system, WebView2, WebKitGTK or Android WebView themselves, and denial of service by an administrator against their own machine.

## Verifying downloads

Every release asset has a SHA-256 digest published on the release page and in the README. Compare it with the file you downloaded before running it.
