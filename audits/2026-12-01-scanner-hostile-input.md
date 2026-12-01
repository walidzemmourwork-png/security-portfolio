# ORVEX Security Scanner: what a hostile server could do to it

| | |
|---|---|
| Date | 2026-12-01 |
| Target | My own tool, [ORVEX Security Scanner](https://github.com/walidzemmourwork-png/orvex-security-scanner) 0.2.0 |
| Found, fixed and tested by | Claude (Anthropic AI) at my direction |
| My technical review | **Not done yet** |

## Question
A scanner reads data chosen by the server it examines. Can that server stall it, crash it or mislead it?

## Method
Review of every place where remote data is parsed, a small reproduction for each suspicion,
then a failing test, a fix and a rerun. All measurements are local, on one Mac with Python 3.14.

## Results

| Issue | Class | Before (0.2.0) | After (0.3.0) |
|---|---|---|---|
| 24 blank lines served as `/.env` | exponential regex backtracking (CWE-1333) | 5.6 s, doubling with each extra line; a full-size body did not finish | under 1 s for a 64 KiB body |
| 60,000 digits in a `Server` header | quadratic regex time (CWE-1333) | 19 s | under 1 s |
| 100 headers of 32,000 CSP values | uncontrolled resource use (CWE-400) | 34 s, 2.7 GB of memory | 0.4 s, 27 MB |
| HSTS `max-age` with 5,000 digits | unhandled exception | traceback | handled |
| `Location: http://[broken` | unhandled exception | traceback | reported as a redirect not followed |
| `frame-ancestors *` | false negative | treated as protected | reported |
| Non-encodable header text on an ASCII console | unhandled exception | traceback | replaced with `?` |
| Unwritable report path, negative timeout | error handling | traceback or misleading message | exit code 2 with a message |

Also added: a finding for referrer policies that leak full URLs. The test suite grew from 54 to 73 tests.

## Impact
The first five let a scanned server deny service to the person running the scan. None gives code execution
or access to data. The false negative could have led someone to believe a page could not be framed.

## Root cause of the worst one
```python
r"\A(?:\s*(?:#[^\n]*)?\n)*..."
```
`\s` also matches `\n`, so a run of newlines can be split between `\s*` and `\n` in exponentially many ways.
When the match fails, the engine tries them all. The fix gives each repetition exactly one newline:

```python
r"\A(?:[ \t\r\f\v]*(?:#[^\n]*)?\n)*..."
```

## Reproduce
In the scanner repository, `python -m unittest tests.test_hostile_input` passes on 0.3.0.
Copy that test file onto 0.2.0 to see it fail (the full-size body test will not terminate: stop it).

## Lessons
Treat every response as attacker input; test with adversarial sizes, not only typical values;
avoid two adjacent repetitions that can match the same character.
