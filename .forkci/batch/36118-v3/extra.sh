#!/usr/bin/env bash
# 36118 v3: the programs of the review and of v3 with both compilers, the RawHtml tests, each part switched off, the three patches
# together, C of existing programs, -autofree, and at last the tests near the change (as extra-near.sh).
source new/.forkci/config; noci="env -u GITHUB_JOB -u CI -u GITHUB_ACTIONS"; export VJOBS=4 VTEST_HIDE_OK=1 VTEST_TIMEOUT=600
P=$PWD/new/.forkci/probes; M=$P/zz_matrix; N=$P/zz_v3; root=$PWD; t=$(mktemp -d); bad=0; export RESULT t root noci
T1=vlib/v/tests/generic_box_of_main_type_named_like_lib_type/generic_box_of_main_type_named_like_lib_type_test.v
T2=vlib/v/tests/main_type_named_like_module_type_in_generics/main_test.v
OB=$BASEV ON=$NEWV; mkdir -p "$t/ob" "$t/on"
echo "== optimised compilers"
(cd base && VTMP=$t/ob VCACHE=$t/ob $noci "$BASEV" -cc gcc -cflags -O1 -o vob cmd/v > "$t/ob.log" 2>&1) & p1=$!
(cd new && VTMP=$t/on VCACHE=$t/on $noci "$NEWV" -cc gcc -cflags -O1 -o von cmd/v > "$t/on.log" 2>&1) & p2=$!
if wait $p1 && [ -x base/vob ]; then OB=$root/base/vob; else echo "base not optimised: $(tail -1 "$t/ob.log")"; fi
if wait $p2 && [ -x new/von ]; then ON=$root/new/von; else echo "new not optimised: $(tail -1 "$t/on.log")"; fi
echo "at $SECONDS s"
python3 "$N/gen_v3.py" "$t/cells" > "$t/all" || { echo "PROGRAMS NOT MADE"; bad=1; }
cells() { BASEV=$OB NEWV=$ON python3 "$M/run.py" "$t/cells" "$1" "$RESULT/$2" "$3" ${4:+"$4"}; }
echo "== questions of v3 and of the review, sum types, aliases of builtin types"
{ grep '^y_v3_\|^x_z_std_v3' "$t/all"; grep '^x_' "$t/all"; grep '^y_' "$t/all"; } | awk '!s[$0]++' > "$t/q"
cells "$t/q" questions 600; grep -v '^fine' "$RESULT/questions.txt"; echo "at $SECONDS s"
echo "== tests of RawHtml, both compilers"
tst() { v=$1; dir=$2; f=$3; w=$(mktemp -d -p "$t"); (cd "$dir" && VTMP=$w VCACHE=$w $noci timeout 200 "$v" -silent test "$f" > "$w/o" 2>&1); r=$?
  [ $r = 0 ] || { echo "== $v $f rc=$r"; tail -c 1800 "$w/o"; } >> "$RESULT/tests.detail.txt"; echo $r; }
export OB ON; export -f tst
printf '%s\n' vlib/veb/csrf/csrf_test.v vlib/v/compiler_tests/veb_rawhtml_escape_codegen_test.v vlib/veb/tests/template_rendering_test.v vlib/veb/jsonenc_test.v |
  xargs -P 2 -I{} bash -c 'echo "RAWHTML base=$(tst "$OB" "$root/base" {}) new=$(tst "$ON" "$root/new" {}) {}"' | tee "$RESULT/rawhtml.txt"
grep -q 'new=[1-9]' "$RESULT/rawhtml.txt" && bad=1
echo "== constructs and types, the main ones first; at $SECONDS s"
for k in st as ar ai ba sc mp op ge en; do grep -E "__${k}__st$" "$t/all"; done > "$t/m"; cells "$t/m" matrix 480
grep -v '^fine\|^unsupported ' "$RESULT/matrix.txt" | head -300; grep -q '^REGRESSION' "$RESULT/questions.txt" "$RESULT/matrix.txt" && bad=1
echo "== flags and -autofree; at $SECONDS s"
{ grep -E '^y_v3_(match|sum|same|al|var)|^x_z_std|^x_sum' "$t/all"; grep -xE '(match|selm|is|ctunal)__(st|as)__st' "$t/all"; } | awk '!s[$0]++' > "$t/f"
cells "$t/f" flags 80 '-cc gcc|-no-parallel'; grep -E '\](WRONG|[A-Z])' "$RESULT/flags.txt" | head -40
for w in ob on; do V=$OB; [ $w = on ] && V=$ON; printf '#!/bin/sh\nexec %s -autofree "$@"\n' "$V" > "$t/af_$w"; chmod +x "$t/af_$w"; done
grep -xE '(is|lit|match2|matchl)__(st|as|sc)__st' "$t/all" > "$t/a"; (OB=$t/af_ob; ON=$t/af_on; cells "$t/a" autofree 50; cat "$RESULT/autofree.txt")
echo "== each part switched off: the changed tests must fail; at $SECONDS s"
cd new || exit 1; python3 "$N/mut_v3.py" --check || bad=1
mut() { m=$1; d=$t/mut/$m; mkdir -p "$d/w"; cp -r cmd vlib v.mod "$d/"; ln -s "$root/new/thirdparty" "$d/thirdparty"; cd "$d" || exit
  if ! { python3 "$N/mut_v3.py" "$m" && VTMP=$d/w VCACHE=$d/w $noci "$ON" -o vm cmd/v; } > log 2>&1; then echo "PART $m not built: $(tail -2 log | tr '\n' ' ')"; exit; fi
  s=; for f in $T1 $T2 vlib/v/compiler_tests/veb_rawhtml_escape_codegen_test.v; do
    if VTMP=$d/w VCACHE=$d/w $noci timeout 200 ./vm -silent test "$f" > o 2>&1; then s="$s pass"; else s="$s FAIL"; { echo "== $m $f"; grep -aE 'assert|error|panic|value' o | head -8; } >> "$RESULT/parts.detail.txt"; fi; done
  echo "PART $m:$s"; case "$s" in *FAIL*) ;; *) echo "$m" >> "$t/untested";; esac; }
export -f mut; export N T1 T2
python3 "$N/mut_v3.py" | timeout 330 xargs -P 4 -I{} bash -c 'mut {}' | tee "$RESULT/parts.txt"
if [ -f "$t/untested" ]; then while read -r m; do
  BASEV=$ON NEWV=$t/mut/$m/vm python3 "$M/run.py" "$t/cells" "$t/q" "$RESULT/part_$m" 70; grep '^REGR' "$RESULT/part_$m.txt" | head -12; done < "$t/untested"; fi
echo "== together with 35898-v6 and 38929; at $SECONDS s"
d=$t/join; mkdir -p "$d/w"; cp -r cmd vlib v.mod "$d/"; ln -s "$root/new/thirdparty" "$d/thirdparty"; cd "$d" || exit 1
if git apply --whitespace=nowarn "$N/35898-v6.patch" && git apply --whitespace=nowarn "$N/38929.patch" && VTMP=$d/w VCACHE=$d/w $noci "$ON" -o vj cmd/v > log 2>&1; then
  for f in $T1 $T2 vlib/v/tests/same_name_interface_and_sumtype/same_name_interface_and_sumtype_test.v vlib/v/tests/generics/explicit_generic_call_args_inside_generic_fn_test.v; do
    VTMP=$d/w VCACHE=$d/w $noci timeout 200 ./vj -silent test "$f" > o 2>&1; r=$?; echo "JOIN rc=$r $f"; [ $r = 0 ] || { bad=1; grep -aE 'assert|error|panic' o | head -5; }; done
else echo "JOIN FAILED"; tail -5 log; bad=1; fi
echo "== C of existing programs; at $SECONDS s"; cd "$root/new" || exit 1; mkdir -p "$RESULT/cdiff"
cp "$OB" vob; cp "$ON" von 2>/dev/null # both in new/, so that they read the same vlib
one() { f=$1; k=$(echo "$f" | tr / _); d=$t/cd/$k; mkdir -p "$d/b" "$d/n"
  (VTMP=$d/b VCACHE=$d/b $noci timeout 120 ./vob -no-parallel -nocache -o "$d/b.c" "$f" > "$d/b.log" 2>&1); r1=$?
  (VTMP=$d/n VCACHE=$d/n $noci timeout 120 ./von -no-parallel -nocache -o "$d/n.c" "$f" > "$d/n.log" 2>&1); r2=$?
  for x in b n; do [ ! -f "$d/$x.c" ] || sed -E -i "s#$d/[bn]#DIR#g; s#/(base|new)/#/X/#g; s#\bvo[bn]\b#vX#g; s#\b[0-9a-f]{7,40}\b#HASH#g" "$d/$x.c"; done
  r=same; if [ $r1 != 0 ] || [ $r2 != 0 ]; then r="rc=$r1/$r2"; [ $r1 = $r2 ] || r="DIFFERENT $r"
  elif ! cmp -s "$d/b.c" "$d/n.c"; then r=DIFFERENT; diff "$d/b.c" "$d/n.c" | head -60 > "$RESULT/cdiff/$k.diff"; fi
  echo "C $r $f"; rm -rf "$d"; }
export -f one
{ echo cmd/v; ls vlib/veb/csrf/csrf_test.v vlib/veb/tests/*_test.v vlib/toml/*_test.v vlib/encoding/cbor/*_test.v vlib/x/json2/*_test.v
  find vlib/v/tests -name '*_test.v' | grep -E 'named|collision|same_name|homonym|alias|sumtype|comptime' | shuf --random-source=<(yes); } 2>/dev/null | awk '!s[$0]++' > "$t/cl"
timeout 150 xargs -P 4 -I{} bash -c 'one {}' < "$t/cl" > "$RESULT/cdiff.txt"
echo "listed $(wc -l < "$t/cl"), done $(wc -l < "$RESULT/cdiff.txt"): $(awk '{print $2}' "$RESULT/cdiff.txt" | sort | uniq -c | tr '\n' ' ')"; grep DIFFERENT "$RESULT/cdiff.txt" | head -40
echo "== tests near the change; at $SECONDS s"; cd "$root" || exit 1
export VTEST_FAILED_LIST=$RESULT/near-failed.txt; : > "$VTEST_FAILED_LIST"
(cd new && $noci timeout 1500 "$ON" -silent test $NEAR > "$RESULT/near.log" 2>&1; echo "NEAR rc=$?: $NEAR"; grep -a Summary "$RESULT/near.log" | tail -1)
sort -u "$VTEST_FAILED_LIST" > near-list; unset VTEST_FAILED_LIST
while read -r f; do [ -n "$f" ] || continue; f="vlib/${f#*vlib/}"
  (cd new && $noci timeout 600 "$NEWV" -silent test "$f") > "$RESULT/near.new.log" 2>&1; rn=$?; rb=absent
  [ ! -f "base/$f" ] || { (cd base && $noci timeout 600 "$BASEV" -silent test "$f") > "$RESULT/near.base.log" 2>&1; rb=$?; }
  k=NEW; [ $rn = 0 ] && k=ONCE; [ $rn != 0 ] && [ "$rb" != 0 ] && [ "$rb" != absent ] && k=PREEXISTING; [ $k = NEW ] && bad=1
  echo "NEAR-FAIL-$k new=$rn base=$rb $f"; grep -aE 'assert|error:|panic' "$RESULT/near.new.log" | head -3 | cut -c1-220; done < near-list
echo "end at $SECONDS s"; exit $bad
