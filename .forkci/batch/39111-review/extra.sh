# Time of both compilers on the same source, both built in the same way by the base compiler.
o=$RESULT/extra-time.txt; : > "$o"; d=$PWD/xt; mkdir -p "$d"; B=$PWD/base/v
for w in base new; do (cd "$w" && VTMP=$d/t VCACHE=$d/c "$B" -prod -cc gcc -o "$PWD/vt" cmd/v) > "$d/$w.log" 2>&1 || { echo "BUILD $w failed" >> "$o"; tail -5 "$d/$w.log" >> "$o"; }; done
cp base/vt "$d/vbase"; cp new/vt "$d/vnew"; cp "$d/vbase" base/vt1; cp "$d/vnew" base/vt2
cd base; for i in 1 2 3 4 5 6 7 8; do for w in vt1 vt2; do s=$(date +%s%N); VTMP=$d/t VCACHE=$d/c ./$w -o "$d/$w.c" cmd/v > /dev/null 2>&1; echo "$w $(( ($(date +%s%N) - s) / 1000000 ))" >> "$d/times"; done; done
for w in vt1 vt2; do echo "TIME $w (vt1 = base, vt2 = patched): median $(grep "^$w " "$d/times" | awk '{print $2}' | sort -n | sed -n 5p) ms of $(grep "^$w " "$d/times" | awk '{print $2}' | sort -n | tr '\n' ' ')" >> "$o"; done
cmp "$d/vt1.c" "$d/vt2.c" > /dev/null && echo "C of cmd/v: the same" >> "$o" || echo "C of cmd/v: $(diff "$d/vt1.c" "$d/vt2.c" | grep -c '^[<>]') different lines: $(diff "$d/vt1.c" "$d/vt2.c" | head -6)" >> "$o"
cat "$o"; exit 0
