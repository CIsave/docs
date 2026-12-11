#!/usr/bin/env bash
# Verifies every locale has all pages and no forbidden terms appear.
set -u
cd "$(dirname "$0")/.."
files="README.md getting-started.md runners.md migration.md caching.md billing.md organizations.md api.md a2a.md security.md faq.md troubleshooting.md"
fail=0
for l in en zh-CN ja ko de es; do
  for f in $files; do
    [ -f "$l/$f" ] || { echo "MISSING $l/$f"; fail=1; }
  done
done
hits=$(grep -rniE 'aliyun|alibaba|阿里|spot|抢占|ecs\.|i-0x|i-6we' --include='*.md' . | grep -v '^./scripts/' || true)
if [ -n "$hits" ]; then echo "FORBIDDEN:"; echo "$hits"; fail=1; fi
[ $fail -eq 0 ] && echo "OK: 6 locales x 12 files, 0 forbidden hits"
exit $fail
