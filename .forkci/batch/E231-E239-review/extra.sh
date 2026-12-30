#!/usr/bin/env bash
# E239: the time of the unmodified compiler for a chain of slices and method calls, by its length.
# Only the compiler runs (-o x.c). A kind ends with the first length that does not finish in 60 s.
o=$RESULT/chain.txt; : > "$o"; d=$PWD/chain; mkdir -p "$d/t" "$d/c"; export VTMP=$d/t VCACHE=$d/c
prog() { # kind, number of links
  local link body base; case $1 in
    generic_open|list_open|list_param|text_open) link='.clone()[0..]';;
    generic_closed|list_closed) link='.clone()[0..2]';;
    list_calls) link='.clone()';;
    list_slices) link='[0..]';;
  esac
  body=''; for ((i = 0; i < $2; i++)); do body+=$link; done
  case $1 in
    generic_*) printf 'fn same[T](x T) T {\n\treturn x\n}\n\nfn part[T](s T) int {\n\treturn same(s)%s.len\n}\n\nfn main() {\n\tprintln(part([1, 2, 3]))\n}\n' "$body";;
    list_param) printf 'fn part(s []int) int {\n\treturn s%s.len\n}\n\nfn main() {\n\tprintln(part([1, 2, 3]))\n}\n' "$body";;
    text_open) printf "fn main() {\n\ts := 'abc'\n\tprintln(s%s)\n}\n" "$body";;
    *) printf 'fn main() {\n\ts := [1, 2, 3]\n\tprintln(s%s.len)\n}\n' "$body";;
  esac
}
one() {
  local k=$1 n s e rc c crc; for n in 2 4 6 8 10 12 14 16; do
    prog "$k" "$n" > "$d/${k}_$n.v"
    s=$(date +%s%N); timeout 60 "$BASEV" -check "$d/${k}_$n.v" > "$d/${k}_$n.chk" 2>&1 < /dev/null; crc=$?; c=$(( ($(date +%s%N) - s) / 1000000 ))
    s=$(date +%s%N); timeout 60 "$BASEV" -o "$d/${k}_$n.c" "$d/${k}_$n.v" > "$d/${k}_$n.log" 2>&1 < /dev/null; rc=$?; e=$(( ($(date +%s%N) - s) / 1000000 ))
    echo "CHAIN $k links=$n check_ms=$c check_rc=$crc c_ms=$e c_rc=$rc lines=$(wc -l < "$d/${k}_$n.c" 2>/dev/null)"; rm -f "$d/${k}_$n.c"
    [ $rc = 124 ] && break
  done
}
export -f prog one; export d BASEV
"$BASEV" -o "$d/warm.c" base/examples/hello_world.v > /dev/null 2>&1 < /dev/null
printf '%s\n' generic_open list_open list_param text_open generic_closed list_closed list_calls list_slices | timeout 900 xargs -P 2 -I{} bash -c 'one {}' >> "$o" 2>&1
sort -t= -k1,1 -s "$o"; for f in "$d"/*_4.log; do [ -s "$f" ] && { echo "== $(basename "$f")"; head -4 "$f"; }; done
exit 0
