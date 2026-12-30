# E318: which switch matters (parallel or module cache), and the generated C of the module function in both modes.
d=$PWD/xd; mkdir -p "$d"; o=$RESULT/extra-E318.txt; : > "$o"; L='issue issue_ctl omitted struct_literal variadic option in_main from_main imported_function'
one() { p=$1; for m in par ser; do f=; [ $m = ser ] && f=-no-parallel
  for n in cache nocache; do c=; [ $n = nocache ] && c=-nocache; (cd new/.forkci/probes/$p && VCACHE=$d/$p-$m-$n VTMP=$d/$p-$m-$n timeout 170 "$NEWV" $c $f -o "$d/$p-$m-$n.exe" .) > "$d/$p-$m-$n.log" 2>&1; echo $? > "$d/$p-$m-$n.rc"; done
  (cd new/.forkci/probes/$p && VCACHE=$d/$p-$m-c VTMP=$d/$p-$m-c timeout 170 "$NEWV" $f -o "$d/$p-$m.c" .) > /dev/null 2>&1; done; }
for p in $L; do one $p & done; wait
for p in $L; do for m in par ser; do for n in cache nocache; do echo "== $p $m $n rc=$(cat "$d/$p-$m-$n.rc") $(grep -aoE 'undefined reference.*|unresolved reference.*' "$d/$p-$m-$n.log" | sort -u | head -2 | tr '\n' ' ')"; done
  grep -nE '\b(create|build)\(|__(create|build)\b' "$d/$p-$m.c" | cut -c1-260 | head -12; done; done >> "$o"
cat "$o"; exit 0
