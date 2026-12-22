#!/bin/bash
# SPDX-FileCopyrightText: 2026 Kanato Aketagawa
# SPDX-License-Identifier: BSD-3-Clause

ng () {
    echo "${1}行目のテスト失敗" >&2
    res=1
}

res=0
err=$(mktemp)
trap 'rm -f "$err"' EXIT

# 正常なインデント
out=$(printf 'def hello():\n    print("Hello")\n' | ./indentcheck 2>"$err")
status=$?
[ "$status" = 0 ] || ng "$LINENO"
[ -z "$out" ] || ng "$LINENO"
[ ! -s "$err" ] || ng "$LINENO"

# 2スペースのインデント
out=$(printf 'def hello():\n  print("Hello")\n' | ./indentcheck 2>"$err")
status=$?
[ "$status" = 1 ] || ng "$LINENO"
[ "$out" = "2" ] || ng "$LINENO"
grep -q '2行目: インデントが4の倍数ではありません' "$err" || ng "$LINENO"

# タブによるインデント
out=$(printf 'def hello():\n\tprint("Hello")\n' | ./indentcheck 2>"$err")
status=$?
[ "$status" = 1 ] || ng "$LINENO"
[ "$out" = "2" ] || ng "$LINENO"
grep -q '2行目: タブによるインデントがあります' "$err" || ng "$LINENO"

# 空の入力
out=$(printf '' | ./indentcheck 2>"$err")
status=$?
[ "$status" = 0 ] || ng "$LINENO"
[ -z "$out" ] || ng "$LINENO"
[ ! -s "$err" ] || ng "$LINENO"

# 複数行のエラー
out=$(printf 'def hello():\n  print("Hello")\n   print("World")\n' | ./indentcheck 2>"$err")
status=$?
[ "$status" = 1 ] || ng "$LINENO"
[ "$out" = $'2\n3' ] || ng "$LINENO"
[ "$(wc -l < "$err")" -eq 2 ] || ng "$LINENO"

# 4スペースのインデント
out=$(printf '    print("Hello")\n' | ./indentcheck 2>"$err")
status=$?
[ "$status" = 0 ] || ng "$LINENO"
[ -z "$out" ] || ng "$LINENO"
[ ! -s "$err" ] || ng "$LINENO"

[ "$res" = 0 ] && echo OK
exit "$res"

