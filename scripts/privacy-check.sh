#!/usr/bin/env bash
# Looks for things that shouldn't be written down here. Prints where, never what.
# It catches common patterns, not everything.
#   bash scripts/privacy-check.sh      exit 0 = nothing found, 1 = have a look
set -uo pipefail
cd "$(dirname "$0")/.." || exit 2

found=0
check() {  # check "<what it looks like>" '<pattern>'
  local hits
  hits=$(grep -rInE --exclude-dir=.git --exclude=privacy-check.sh -e "$2" . | cut -d: -f1,2 | sort -u)
  [ -z "$hits" ] && return
  found=1
  echo "Looks like $1:"
  echo "$hits" | sed 's/^/  /'
}

check "a Social Security number" '(^|[^0-9])[0-9]{3}-[0-9]{2}-[0-9]{4}([^0-9]|$)'
check "a card number"            '(^|[^0-9])([0-9]{4}[ -]){3}[0-9]{4}([^0-9]|$)'
check "an account number"        '(^|[^0-9])[0-9]{9,}([^0-9]|$)'
check "a password"               '([Pp]assword|[Pp]asscode|PIN)[[:space:]]*(:|=|is)[[:space:]]*[^[:space:]]+'
check "a secret key"             '(sk-[A-Za-z0-9_-]{20,}|gh[pousr]_[A-Za-z0-9]{30,}|AKIA[0-9A-Z]{16}|BEGIN [A-Z ]*PRIVATE KEY)'

if [ "$found" -eq 0 ]; then echo "Nothing found. Still, read it once yourself."; else
  echo "Take those out before you save. If one is a false alarm, reword the line."; fi
exit "$found"
