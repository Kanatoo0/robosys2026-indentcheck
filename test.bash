
#!/bin/bash
# SPDX-FileCopyrightText: 2026 Kanato Aketagawa
# SPDX-License-Identifier: BSD-3-Clause

ng () {
    echo "${1}行目のテスト失敗"
    res=1
}

res=0

out=$(printf 'def hello():\n    print("Hello")\n' | ./indentcheck)
[ "$?" = 0 ] || ng "$LINENO"
[ -z "$out" ] || ng "$LINENO"

out=$(printf 'def hello():\n  print("Hello")\n' | ./indentcheck)
[ "$?" = 1 ] || ng "$LINENO"
[ -n "$out" ] || ng "$LINENO"

out=$(printf 'def hello():\n\tprint("Hello")\n' | ./indentcheck)
[ "$?" = 1 ] || ng "$LINENO"
[ -n "$out" ] || ng "$LINENO"

out=$(printf '' | ./indentcheck)
[ "$?" = 0 ] || ng "$LINENO"
[ -z "$out" ] || ng "$LINENO"

out=$(printf 'def hello():\n  print("Hello")\n   print("World")\n' | ./indentcheck)
[ "$?" = 1 ] || ng "$LINENO"
[ -n "$out" ] || ng "$LINENO"

out=$(printf '    print("Hello")\n' | ./indentcheck)
[ "$?" = 0 ] || ng "$LINENO"
[ -z "$out" ] || ng "$LINENO"

[ "${res}" = 0 ] && echo OK
exit "$res"
