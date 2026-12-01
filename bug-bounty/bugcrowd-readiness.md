# Road to a first Bugcrowd engagement

No date is fixed: each stage opens when the previous one is done.

## Stage 0: account and rules
- [ ] Onboarding and any identity verification completed (by me)
- [ ] Read the [Code of Conduct](https://www.bugcrowd.com/resources/hacker-resources/code-of-conduct/) myself, including its rules on generative AI

Bugcrowd expects reports drafted with generative AI to be reviewed and validated by the researcher, and has
announced [measures against unvalidated submissions](https://www.bugcrowd.com/blog/bugcrowd-policy-changes-to-address-ai-slop-submissions/).

## Stage 1: skills
- [ ] At least 5 Academy notes written, including two on access control
- [ ] I can reproduce a finding in Burp Suite from my own notes
- [ ] I can write a report: asset, steps, impact, remediation, evidence ([template](../templates/vulnerability-report.md))
- [ ] I read the [Vulnerability Rating Taxonomy](https://bugcrowd.com/vulnerability-rating-taxonomy) sections for my topics

## Stage 2: choose one engagement
Prefer a web or API scope with clear targets, test accounts I can create myself and explicit safe-harbor wording.
Skip anything whose rules I cannot restate from memory.

## Stage 3: before sending any request
| Question | Answer |
|---|---|
| Exact in-scope targets / excluded targets | |
| Are automated tools allowed? Rate limit? | |
| Required headers or test-account rules | |
| Safe harbor wording | |
| Out-of-scope issue types | |
| Rules on AI assistance | |
| Disclosure rules | |

If an answer is unclear, do not test. Never access other people's data; stop at the first proof and report.

## Stage 4: reporting
- [ ] I reproduced the issue twice, by hand, and every claim in the report comes from what I observed
- [ ] The impact is demonstrated, not assumed
- [ ] No disclosure outside the platform unless the engagement allows it
