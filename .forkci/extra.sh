M=$PWD/new/.forkci/probes/zz_matrix; t=$(mktemp -d); root=$PWD; export BASEV NEWV RESULT
T1=vlib/v/tests/generic_box_of_main_type_named_like_lib_type/generic_box_of_main_type_named_like_lib_type_test.v
T2=vlib/v/tests/main_type_named_like_module_type_in_generics/main_test.v
python3 "$M/gen.py" "$t/cells" > "$t/all"
echo "== other kinds of lib's type, modules"; grep -vE '__st$|^x_' "$t/all" | shuf --random-source=<(yes) > "$t/k"
python3 "$M/run.py" "$t/cells" "$t/k" "$RESULT/kinds" 600; grep -v '^fine\|^unsupported ' "$RESULT/kinds.txt" | head -150
echo "== flags"; grep -E '__(st|as)__st$|^x_' "$t/all" > "$t/f"
python3 "$M/run.py" "$t/cells" "$t/f" "$RESULT/flags" 240 '-cc gcc|-no-parallel|-autofree'; grep -E '\](WRONG|[A-Z])' "$RESULT/flags.txt" | head -60
echo "== C of existing programs"; cd "$root/new"
norm() { sed -E "s#/(base|new)/#/X/#g; s#$2/[bn]#TMP#g" "$1"; }
one() { f=$1; k=$(echo "$f" | tr / _); d=$t/cd/$k; mkdir -p "$d/b" "$d/n" "$RESULT/cdiff"
  VTMP=$d/b VCACHE=$d/b timeout 170 "$BASEV" -no-parallel -nocache -o "$d/b.c" "$f" > "$d/b.log" 2>&1; rb=$?
  VTMP=$d/n VCACHE=$d/n timeout 170 "$NEWV" -no-parallel -nocache -o "$d/n.c" "$f" > "$d/n.log" 2>&1; rn=$?
  r=same; if [ $rb != 0 ] || [ $rn != 0 ]; then r="rc=$rb/$rn"; [ $rb = $rn ] || r="DIFFERENT $r"
  elif ! cmp -s <(norm "$d/b.c" "$d") <(norm "$d/n.c" "$d"); then r=DIFFERENT; diff <(norm "$d/b.c" "$d") <(norm "$d/n.c" "$d") | head -60 > "$RESULT/cdiff/$k.diff"; fi
  echo "CDIFF $r $f"; rm -rf "$d"; }
export -f one norm; export t
{ find vlib/v/tests/interfaces vlib/v/tests/comptime vlib/v/tests/generics vlib/v/tests/closures vlib/v/tests/sumtypes vlib/x/json2 vlib/veb vlib/orm vlib/arrays vlib/v/tests/*named* vlib/v/tests/*collision* vlib/v/tests/same_name* -name '*_test.v' | sort -u | shuf --random-source=<(yes); } > "$t/l0"
{ echo cmd/v; grep -E 'named|collision|same_name|homonym|veb|orm|json2' "$t/l0" | head -160; cat "$t/l0"; } | awk '!s[$0]++' > "$t/list"
timeout 500 xargs -P 4 -I{} bash -c 'one {}' < "$t/list" > "$RESULT/cdiff.txt"
echo "listed $(wc -l < "$t/list"), run $(wc -l < "$RESULT/cdiff.txt")"; awk '{print $2}' "$RESULT/cdiff.txt" | sort | uniq -c; grep DIFFERENT "$RESULT/cdiff.txt" | head -60
echo "== parts of the patch"; mkdir -p "$t/m"
for m in $(python3 "$M/mut.py"); do [ $SECONDS -gt 2700 ] && { echo "MUT $m not run"; continue; }; git checkout -q vlib; python3 "$M/mut.py" "$m" || continue
  VTMP=$t/m VCACHE=$t/m ./v -g -o "./v_$m" cmd/v > "$t/m/log" 2>&1 || { echo "MUT $m does not build"; tail -5 "$t/m/log"; continue; }
  git checkout -q vlib; s=
  for f in $T1 $T2; do VTMP=$t/m VCACHE=$t/m timeout 200 "./v_$m" -silent test "$f" > "$t/m/o" 2>&1 && s="$s pass" || { s="$s FAIL"; { echo "== $m $f"; head -c 1500 "$t/m/o"; } >> "$RESULT/mut.txt"; }; done
  echo "MUT $m:$s"; case "$s" in *FAIL*) ;; *) grep -E '__(st|ar|as|ba|sc|ge|op)__st$|^x_' "$t/all" | shuf --random-source=<(yes) > "$t/s"
    BASEV=$NEWV NEWV=$PWD/v_$m python3 "$M/run.py" "$t/cells" "$t/s" "$RESULT/mut_$m" 100; grep '^REGR' "$RESULT/mut_$m.txt" | head -12;; esac
done
echo "== together with pull request 38468"; git checkout -q vlib
if git apply "$M/pr38468.patch"; then VTMP=$t/m VCACHE=$t/m ./v -g -o ./v_pr cmd/v && for f in $T1 $T2 vlib/v/tests/fn_field_result_main_type_collision/main_test.v vlib/v/tests/generic_alias_nested_call_keeps_int_instance_test.v; do VTMP=$t/m VCACHE=$t/m timeout 200 ./v_pr -silent test "$f" > "$t/m/o" 2>&1; echo "PR rc=$? $f"; done
  grep -E '__(st|ar)__st$|^x_' "$t/all" > "$t/s"; BASEV=$NEWV NEWV=$PWD/v_pr python3 "$M/run.py" "$t/cells" "$t/s" "$RESULT/with_pr" 150; grep '^REGR\|^FIXED' "$RESULT/with_pr.txt"; fi
exit 0
