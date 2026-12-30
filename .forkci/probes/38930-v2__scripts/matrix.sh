# matrix.sh <label> <compiler> <mode flag> : builds all cases of $CASES in one AddressSanitizer binary, leaving out
# the ones that the checker rejects, and runs each case in a process of its own. Writes $RESULT/matrix_<label>.txt.
label=$1; v=$2; mode=$3; d=$(mktemp -d); mkdir -p "$d/src" "$d/tmp" "$d/cache" "$d/rejected"; cp "$CASES"/*.v "$d/src/"
out=$RESULT/matrix_$label.txt; : > "$out"; export VTMP=$d/tmp VCACHE=$d/cache
printf "Module { name: 'm' }\n" > "$d/src/v.mod"
dispatcher() { (cd "$d/src"; echo 'module main'; echo; echo 'fn main() {'; echo '	name := arguments()[1]'; echo '	for round in 0 .. 3 {'; echo '		match name {'
  for f in *.v; do n=${f%.v}; case $n in common|main) continue;; esac; echo "			'$n' { case_$n(round) }"; done; echo "			else { panic('no case') }"; echo '		}'; echo '	}'; echo "	println('ok')"; echo '}'); }
for i in 1 2 3 4 5 6; do
  dispatcher > "$d/main.tmp"; mv "$d/main.tmp" "$d/src/main.v"
  timeout 250 "$v" $mode -gc none -g -nocolor -message-limit 1000 -cc clang -cflags "-fsanitize=address" -o "$d/prog" "$d/src" > "$d/log" 2>&1 && break
  bad=$(grep -a ': error: ' "$d/log" | grep -aoE '[a-z_A-Z0-9]+\.v:[0-9]+' | sed 's/\.v:.*//' | sort -u | grep -vE '^(common|main)$')
  if [ -z "$bad" ]; then echo "BUILD FAILED $label" >> "$out"; head -c 3000 "$d/log" >> "$out"; break; fi
  for n in $bad; do [ -f "$d/src/$n.v" ] || continue; echo "$n REJECTED $(grep -a ': error: ' "$d/log" | grep -a "$n\.v:" | head -1 | sed 's/.*: error: //' | cut -c1-230)" >> "$out"; mv "$d/src/$n.v" "$d/rejected/"; done
done
run1() { n=$1; ASAN_OPTIONS=detect_leaks=1 timeout 60 "$d/prog" "$n" > "$d/$n.o" 2> "$d/$n.e"; rc=$?
  if grep -q 'BADVALUE' "$d/$n.e"; then r="BADVALUE $(grep -a -m1 BADVALUE "$d/$n.e")"
  elif grep -q 'detected memory leaks' "$d/$n.e"; then r="leaks $(python3 "$S/leaks.py" "$d/$n.e")"; [ "$r" = "leaks none" ] && r=clean
  elif grep -q 'ERROR: AddressSanitizer' "$d/$n.e"; then r="$(grep -a -m1 'ERROR: AddressSanitizer' "$d/$n.e" | sed 's/.*AddressSanitizer: //;s/ on .*//;s/ 0x.*//' | cut -c1-60)"
  elif [ $rc = 0 ]; then r=clean; else r="rc=$rc $(head -c 150 "$d/$n.e" | tr '\n' ' ')"; fi
  echo "$n $r"; }
export -f run1; export d S=$(cd "$(dirname "$0")" && pwd)
[ -x "$d/prog" ] && (cd "$d/src"; ls *.v | sed 's/\.v$//' | grep -vE '^(common|main)$' | xargs -P 4 -I{} bash -c 'run1 {}') >> "$out"
for n in $SHOW; do [ -f "$d/$n.e" ] && { echo "===== $n"; head -90 "$d/$n.e"; } >> "$RESULT/asan_$label.txt"; done
sort -o "$out" "$out"
echo "MATRIX $label: $(grep -c ' clean' "$out") clean, $(grep -c ' leaks ' "$out") leak, $(grep -c 'REJECTED' "$out") rejected, $(grep -vcE ' clean| leaks |REJECTED' "$out") wrong"
