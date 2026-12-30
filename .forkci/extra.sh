# Third round: aliases of main against `$if T is <builtin>` (veb.filter_html), existing tests, one question for each program,
# -autofree against the base, and an experiment with corrections.
M=$PWD/new/.forkci/probes/zz_matrix; t=$(mktemp -d); root=$PWD; export BASEV NEWV RESULT
T1=vlib/v/tests/generic_box_of_main_type_named_like_lib_type/generic_box_of_main_type_named_like_lib_type_test.v
T2=vlib/v/tests/main_type_named_like_module_type_in_generics/main_test.v
python3 "$M/gen.py" "$t/cells" > "$t/all"
echo "== aliases of main"; grep '^x_z_' "$t/all" > "$t/z"
python3 "$M/run.py" "$t/cells" "$t/z" "$RESULT/round3" 300; cat "$RESULT/round3.txt"
echo "== questions"; grep '^y_' "$t/all" > "$t/y"
python3 "$M/run.py" "$t/cells" "$t/y" "$RESULT/round2" 500; cat "$RESULT/round2.txt"
echo "== existing tests"
R="vlib/veb/csrf/csrf_test.v vlib/v/compiler_tests/veb_rawhtml_escape_codegen_test.v vlib/veb/tests/template_rendering_test.v vlib/veb/jsonenc_test.v"
tst() { v=$1; dir=$2; f=$3; w=$t/tst/$(echo "$v$f" | md5sum | cut -c1-12); mkdir -p "$w"; (cd "$dir" && VTMP=$w VCACHE=$w timeout 150 "$v" -silent test "$f" > "$w/o" 2>&1); r=$?
  [ $r = 0 ] || { echo "== $v $f rc=$r"; tail -c 1800 "$w/o"; } >> "$RESULT/tests.detail.txt"; echo $r; }
both() { n=$(tst "$NEWV" "$root/new" "$1"); if [ "$n" != 0 ] || [ "$2" = all ]; then b=$(tst "$BASEV" "$root/base" "$1"); else b=-; fi; echo "TEST base=$b new=$n $1"; }
export -f tst both; export t root
printf '%s\n' $R | xargs -P 2 -I{} bash -c 'both {} all' | tee "$RESULT/tests.txt"
(cd new; { ls vlib/v/compiler_tests/*{generic,comptime,alias,interface,sumtype,sum_type,match,closure,veb,json,collision,homonym,same_name,reflect}*_test.v; ls vlib/json2/*_test.v vlib/toml/*_test.v vlib/encoding/cbor/*_test.v vlib/flag/*_test.v vlib/net/jsonrpc/*_test.v vlib/veb/*_test.v vlib/di/*_test.v vlib/config/*_test.v
  grep -rlE '^type [A-Z][A-Za-z]* = ' vlib/v/tests --include=*_test.v | xargs grep -lE '\$if|\$for|\[T\]'; } 2>/dev/null | sort -u | shuf --random-source=<(yes)) > "$t/tl"
timeout 700 xargs -P 4 -I{} bash -c 'both {} new' < "$t/tl" >> "$RESULT/tests.txt"
echo "listed $(wc -l < "$t/tl"), run $(wc -l < "$RESULT/tests.txt")"; grep -v 'new=0' "$RESULT/tests.txt"
echo "== autofree"; for w in base new; do V=$BASEV; [ $w = new ] && V=$NEWV; printf '#!/bin/sh\nexec %s -autofree "$@"\n' "$V" > "$t/af_$w"; chmod +x "$t/af_$w"; done
grep -xE '(is|lit|match2|matchl)__(st|as|sc)__st' "$t/all" > "$t/a"
BASEV=$t/af_base NEWV=$t/af_new python3 "$M/run.py" "$t/cells" "$t/a" "$RESULT/autofree" 90; cat "$RESULT/autofree.txt"
echo "== flags"; { cat "$t/z"; grep -E 'proto|third|sum_is|unal|var_|al_guard_' "$t/y"; } > "$t/f"
python3 "$M/run.py" "$t/cells" "$t/f" "$RESULT/round2_flags" 150 '-cc gcc|-no-parallel'; grep -E '\](WRONG|[A-Z])' "$RESULT/round2_flags.txt" | head -60
echo "== aliases and interfaces without printing"; grep -E '__(ai|as|al|ba|su)__st$' "$t/all" > "$t/al"
python3 "$M/run.py" "$t/cells" "$t/al" "$RESULT/aliases" 300; grep '^STILL\|^REGR' "$RESULT/aliases.txt"
[ $SECONDS -gt 2500 ] && { echo "no time for the experiment"; exit 0; }
echo "== experiment: corrections"; cd "$root/new"; mkdir -p "$t/m"
python3 "$M/fix.py" && VTMP=$t/m VCACHE=$t/m ./v -g -o ./v_fix cmd/v || exit 0
export BASEV=$NEWV NEWV=$PWD/v_fix
for f in $T1 $T2 $R; do echo "FIX rc=$(tst "$NEWV" "$PWD" "$f") $f"; done
cat "$t/z" "$t/y" > "$t/zy"
python3 "$M/run.py" "$t/cells" "$t/zy" "$RESULT/fix_round2" 200; grep '^REGR\|^FIXED' "$RESULT/fix_round2.txt"
grep -E '__(st|ar|sc|mp|ge)__st$|^x_' "$t/all" | grep -v '^x_z_' > "$t/s"
python3 "$M/run.py" "$t/cells" "$t/s" "$RESULT/fix_matrix" 250; grep '^REGR\|^FIXED' "$RESULT/fix_matrix.txt"
exit 0
