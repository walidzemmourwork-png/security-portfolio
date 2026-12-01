# Security research portfolio

Early-career security researcher based in France, learning web and API security.
I only test systems I own or am explicitly authorized to test.

Every item says what I did and what an AI assistant did. Status as of 2026-12-01.

## Work

| Work | Kind | My part | AI part (Claude) |
|---|---|---|---|
| [ORVEX Security Scanner](https://github.com/walidzemmourwork-png/orvex-security-scanner) 0.3.0 | tool, 73 tests, CI on Linux, macOS and Windows | request, priorities | design, code, tests, documentation ([log](https://github.com/walidzemmourwork-png/orvex-security-scanner/blob/main/AI-ASSISTANCE.md)) |
| [Hostile-server review of the scanner](audits/2026-12-01-scanner-hostile-input.md) | technical report | direction | found, fixed and tested the issues |
| [Security review of my studio website](audits/2026-12-01-website-review.md) | audit report | authorization, approvals, delivery test | review, tests, fixes, retest |

My own technical review of this work is still pending. I will record it here and in the log, with commits.

## Verify it yourself

```sh
git clone https://github.com/walidzemmourwork-png/orvex-security-scanner
cd orvex-security-scanner
pip install .
python -m unittest
```

The repository also has an [offline demo](https://github.com/walidzemmourwork-png/orvex-security-scanner/tree/main/examples)
with its expected output, and its [CI runs](https://github.com/walidzemmourwork-png/orvex-security-scanner/actions).

The website report relies on offline tests whose code stays private, because it exercises private source.

## Learning

| Item | Status |
|---|---|
| [Study plan](training/PLAN.md) | starts 2026-12-02 |
| [Local labs](labs/) (Juice Shop, WebGoat) | environments ready, no exercise solved yet |
| [Web Security Academy](training/portswigger/) | no notes yet |

## Open source and bug bounty

| Item | Status |
|---|---|
| [Contributions](contributions/) | none submitted; project policies reviewed |
| [Bug bounty](bug-bounty/) | preparation only; no submissions |

Templates for reports and lab notes are in [`templates/`](templates/).
