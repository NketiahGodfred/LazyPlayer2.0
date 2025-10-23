#!/usr/bin/env bash
RE='ETSCTF[A-Za-z0-9_\-]{1,120}'
OUT="found_flags.txt"
: > "$OUT"

# /proc/1/environ (null-separated)
[ -r /proc/1/environ ] && tr '\0' '\n' < /proc/1/environ | grep -aoE "$RE" >>"$OUT" 2>/dev/null

# passwd and shadow
for f in /etc/passwd /etc/shadow; do
  [ -r "$f" ] && grep -aoE "$RE" "$f" >>"$OUT" 2>/dev/null
done

# /root: text grep then strings on files for embedded matches
ls /root | grep "ETSCF*"

# output unique results
if [ -s "$OUT" ]; then
  grep -v '^ETSCTF_FLAG$' "$OUT" | sort -u
else
  echo "no ETSCTF tokens found"
fi



