#!/bin/bash
# site.sh PATH STATUS [PATH STATUS ...]: the site checks of the upgrade test
# (decision 0090), run inside the node: each PATH on https://127.0.0.1
# answers STATUS. Each line: pass|fail, check, detail.
r() { printf '%s\t%s\t%s\n' "$1" "$2" "$3"; }
while [ $# -ge 2 ]; do
    got=$(curl -sk -o /dev/null -w '%{http_code}' -m 60 "https://127.0.0.1$1")
    [ "$got" = "$2" ] && r pass "get$1" "$got" || r fail "get$1" "answers $got, wants $2"
    shift 2
done
