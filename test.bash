#!/bin/bash
# SPDX-FileCopyrightText: 2026 奈良隆平 (Ryuhei Nara)
# SPDX-License-Identifier: BSD-3-Clause

ng () {
	echo "${1}行目が違うよ"
	res=1
}

res=0

out=$(echo １２３ | ./zen2han)
[ "${out}" = 123 ] || ng "$LINENO"

out=$(printf 'ＡＢＣ\xe3\x80\x80ｘｙｚ\n' | ./zen2han)
[ "${out}" = "ABC xyz" ] || ng "$LINENO"

out=$(echo "！？（）" | ./zen2han)
[ "${out}" = "!?()" ] || ng "$LINENO"

out=$(echo "墨田区１－２－３" | ./zen2han)
[ "${out}" = "墨田区1-2-3" ] || ng "$LINENO"

out=$(echo "ｱｲｳ カレー" | ./zen2han)
[ "${out}" = "ｱｲｳ カレー" ] || ng "$LINENO"

out=$(echo -n "" | ./zen2han)
[ "${out}" = "" ] || ng "$LINENO"

out=$(printf '１\n２\n' | ./zen2han)
[ "${out}" = "$(printf '1\n2')" ] || ng "$LINENO"

out=$(echo "１Ａ！" | ./zen2han -d)
[ "${out}" = "1Ａ！" ] || ng "$LINENO"

out=$(echo "１Ａ！" | ./zen2han -a)
[ "${out}" = "１A！" ] || ng "$LINENO"

out=$(echo "１Ａ！" | ./zen2han -s)
[ "${out}" = "１Ａ!" ] || ng "$LINENO"

out=$(echo "１Ａ！" | ./zen2han -d -a)
[ "${out}" = "1A！" ] || ng "$LINENO"

echo １ | ./zen2han -x > /dev/null 2>&1
[ "$?" = 2 ] || ng "$LINENO"

out=$(echo １ | ./zen2han -x 2> /dev/null)
[ "${out}" = "" ] || ng "$LINENO"

printf '\xff\n' | ./zen2han > /dev/null 2>&1
[ "$?" = 1 ] || ng "$LINENO"

out=$(printf '１\xe3\x83\xbc２\xe3\x83\xbc３\n' | ./zen2han -H)
[ "${out}" = "１-２-３" ] || ng "$LINENO"

out=$(printf '０３\xe3\x83\xbc１２３４\xe3\x83\xbc５６７８\n' | ./zen2han)
[ "${out}" = "03-1234-5678" ] || ng "$LINENO"


out=$(printf '１\xe2\x80\x90２\xe2\x88\x92３\n' | ./zen2han)
[ "${out}" = "1-2-3" ] || ng "$LINENO"

out=$(printf 'コ\xe3\x83\xbcヒ\xe3\x83\xbc１\xe3\x83\xbc\n' | ./zen2han -H)
[ "${out}" = "$(printf 'コ\xe3\x83\xbcヒ\xe3\x83\xbc１\xe3\x83\xbc')" ] || ng "$LINENO"

out=$(printf 'あ\xef\xbc\x8dい\n' | ./zen2han -H)
[ "${out}" = "$(printf 'あ\xef\xbc\x8dい')" ] || ng "$LINENO"

out=$(printf '１\xe3\x83\xbc２\n' | ./zen2han -d)
[ "${out}" = "$(printf '1\xe3\x83\xbc2')" ] || ng "$LINENO"

out=$(printf '\xef\xbd\xb1\xef\xbd\xb2\xef\xbd\xb3\n' | ./zen2han -k)
[ "${out}" = "アイウ" ] || ng "$LINENO"

out=$(printf '\xef\xbd\xb6\xef\xbe\x9e\xef\xbe\x8a\xef\xbe\x9f\n' | ./zen2han -k)
[ "${out}" = "ガパ" ] || ng "$LINENO"

out=$(printf '\xef\xbd\xb1Ａ１カ\n' | ./zen2han -k)
[ "${out}" = "アＡ１カ" ] || ng "$LINENO"

out=$(printf '\xef\xbd\xb1\n' | ./zen2han)
[ "${out}" = "$(printf '\xef\xbd\xb1')" ] || ng "$LINENO"

out=$(printf '\xef\xbd\xb1１\n' | ./zen2han -d -k)
[ "${out}" = "ア1" ] || ng "$LINENO"

exit $res
