#!/bin/sh
# Fails if the folder contains secrets or e-mail addresses. Run before every push.
dir="${1:-$(dirname "$0")/..}"
gitleaks dir "$dir" --no-banner --redact || exit 1
if grep -rInE '[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}' "$dir" --exclude-dir=.git --exclude=check-before-publish.sh; then
  echo "E-mail address found: review before publishing." >&2; exit 1
fi
echo "OK: no secrets or e-mail addresses detected"
