# C of some programs, with both compilers, and the reference halves of all programs.
cp /tmp/refs.txt "$RESULT/refs.txt" 2>/dev/null
here=$PWD/new/.forkci
sed -n '/^#PY$/,$p' "$here/extra.sh" | tail -n +2 | sed 's/^#|//' > /tmp/cfn.py
for n in o_int_pass_cap o_int_guard_cap o_int_assign_cap o_int_guard_heap o_int_pass_heap o_int_pass_fora o_int_guard_fora o_int_assign_fora o_int_pass_form o_int_reassign_cap o_int_gopt_cap o_int_gany_cap o_int_interp_cap o_struct_pass_par o_struct_pass_parcap o_struct_guard_parcap nif_int_issue_cap nif_int_gshow_cap nif_int_gany_cap nif_int_mshow_cap nif_int_val_cap nif_int_gshow_fora nif_struct_gshow_par nif_int_gelems_cap nif_int_gdump_cap nif_int_gshow_gcap nif_int_pass_cap; do
  [ -d "$here/probes/$n" ] || continue
  for w in base new; do
    [ $w = base ] && V=$BASEV || V=$NEWV
    d=$(mktemp -d); cp "$here/probes/$n/main.v" "$d/"
    (cd "$d" && VTMP=$d VCACHE=$d/c timeout 120 "$V" -o x.c main.v) > "$d/log" 2>&1
    { echo "// ===== $n $w"; python3 /tmp/cfn.py "$d/x.c" 2>&1 || tail -5 "$d/log"; } >> "$RESULT/c_$w.txt"
  done
done
wc -l "$RESULT"/c_*.txt
exit 0
#PY
#|# cfn.py <c file> : prints the C functions made from the main module's functions.
#|import re, sys
#|lines = open(sys.argv[1], errors='replace').read().split('\n')
#|i = 0
#|while i < len(lines):
#|    l = lines[i]
#|    if l and not l[0].isspace() and l.rstrip().endswith('{') and '(' in l and re.search(r'(main__|anon_fn|\bpar\b|first|second|main__run|\bshow|\bplain)', l) and not l.startswith(('struct', 'union', 'typedef', '#')):
#|        while i < len(lines) and lines[i] != '}':
#|            if not lines[i].startswith('#line'): print(lines[i])
#|            i += 1
#|        print('}')
#|    i += 1
