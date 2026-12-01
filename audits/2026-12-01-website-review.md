# Security review of my studio website

| | |
|---|---|
| Date | 2026-12-01 |
| Authorization | Requested by me, the site owner |
| Performed by | Claude (Anthropic AI) at my direction: review, tests, fix and retest |
| My part | Authorized the work, asked for the corrections, approved removing old deployments, confirmed that a real test request arrived |
| My technical review | **Not done yet** |

## Scope
My studio website, its Cloudflare Pages deployments, the contact-form workers and public DNS.
Third-party platforms, linked client or demo sites and account settings were out of scope.

## Method
- Source review of the published workers.
- Offline tests with stubbed storage, mail and captcha services: no network traffic, no e-mail.
- Low-volume HTTP, TLS and DNS checks against the live site. No load, brute-force or fuzz testing.
- Secret scan of the site folders.

## Findings fixed and retested

| ID | Severity | Weakness | Fix |
|---|---|---|---|
| F-01 | Low | Captcha verification succeeded when the server secret was missing (fail-open) | Fail closed; skipping needs an explicit development setting |
| F-02 | Low | The captcha token's hostname was not compared with the request host | Require both to match |
| F-03 | Medium | Superseded deployments stayed publicly reachable and still ran the form API | The API refuses non-production hosts by default; obsolete deployments removed |

Why F-03 matters: a fix on the production site does not change older deployments. As long as their URLs
answer, the old behaviour remains available, outside the zone's firewall and header rules.

## Before and after

| Check | Before | After |
|---|---|---|
| Offline test suite (12 tests) | 9 pass, 3 fail (one per finding) | 12 pass |
| Form API called on a deployment URL | accepted for processing | `403 host` on the current deployment |
| Deployments reachable | 73 | 1 (the 72 former URLs answer `404`) |

Live behaviour on the production endpoint at the final retest:

| Request | Answer |
|---|---|
| `GET` | 405 |
| `POST` from a foreign origin | 403 |
| `POST` with an empty JSON object | 422 |
| `POST` with an invalid captcha token | 403 |

## Controls that were already in place
HTTPS redirect, TLS 1.2 or newer only, Content-Security-Policy and related headers on the production host,
origin and content-type checks, body size limits, HTML escaping in e-mails, a honeypot field,
expiring download links for attachments and no secrets found by the scan.

## Lessons
1. Test the failure path: missing configuration must close a control, not open it.
2. A verification answer has more fields than `success`; check the ones that bind it to your context.
3. Old deployments are part of the attack surface.

## Limitations
Hosting dashboard settings, Git history and account security were not reviewed. Further hardening items
are open and are intentionally not described here. This review is not a certification.
