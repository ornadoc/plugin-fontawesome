#!/usr/bin/env bash
# Self-test: builds a page with the fontawesome plugin and checks the output.
#   ORNA=/path/to/orna (default: orna on PATH)
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
orna="${ORNA:-orna}"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
export ORNA_PLUGINS="$tmp/plugins"
"$orna" plugin add "$here" >/dev/null

printf 'A :fa[rocket] B :fa[brands github]{color:red} C :fa[<b>]\n\n::: card title:":fa[star] Top"\nx\n:::\n' >"$tmp/a.orna"
printf 'No icons\n' >"$tmp/b.orna"
"$orna" build "$tmp/a.orna" -o "$tmp/a.html" >/dev/null
"$orna" build "$tmp/b.orna" -o "$tmp/b.html" >/dev/null

fail=0
expect() { grep -qF -- "$2" "$tmp/$1" || { echo "FAIL $1: missing $2" >&2; fail=1; }; }
reject() { ! grep -qF -- "$2" "$tmp/$1" || { echo "FAIL $1: has $2" >&2; fail=1; }; }
expect a.html 'A <span class="fa" data-label="rocket"></span> B'
expect a.html '<span class="fa" data-label="brands github" style="color:red"></span>'
expect a.html '<span class="fa" data-label="&lt;b&gt;"></span>'
expect a.html '<div class="orna-title"><span class="fa" data-label="star"></span> Top</div>'
expect a.html 'Font Awesome Free'
expect a.html 'document.querySelectorAll("span.fa[data-label]")'
reject b.html 'Font Awesome'
[[ $fail == 0 ]] && echo "ok"
exit $fail
