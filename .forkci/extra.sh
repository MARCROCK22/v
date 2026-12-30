o=$RESULT/extra-dbg898.txt; : > "$o"; d=$PWD/xd; mkdir -p "$d"
for p in g_arr_len_real g_arr_more; do echo "== $p" >> "$o"; (cd new/.forkci/probes/$p && VCACHE=$d/c VTMP=$d/t ../../../v -nocache -no-parallel -o "$d/$p.c" . ) >> "$o" 2>&1; grep -n -A60 '^\(void\|bool\) \(main__\)\?f_T[A-Za-z_]*int(\(void\)\?) {' "$d/$p.c" >> "$o"; done
cat "$o"; exit 0
