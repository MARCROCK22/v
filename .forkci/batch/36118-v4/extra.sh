#!/usr/bin/env bash
# 36118 v4: each part switched off, the patch together with 35898-v8 and 38929-v2, the programs of the review and of v3 with both
# compilers, flags, C of existing programs, and at last the tests near the change (as extra-near.sh).
source new/.forkci/config; noci="env -u GITHUB_JOB -u CI -u GITHUB_ACTIONS"; export VJOBS=4 VTEST_HIDE_OK=1 VTEST_TIMEOUT=600
P=$PWD/new/.forkci/probes; M=$P/zz_matrix; N=$P/zz_v4; root=$PWD; t=$(mktemp -d); bad=0; export RESULT t root noci
T1=vlib/v/tests/generic_box_of_main_type_named_like_lib_type/generic_box_of_main_type_named_like_lib_type_test.v
T2=vlib/v/tests/main_type_named_like_module_type_in_generics/main_test.v
OB=$BASEV ON=$NEWV; mkdir -p "$t/ob" "$t/on" "$t/w"
echo "== optimised compilers"
(cd base && VTMP=$t/ob VCACHE=$t/ob $noci "$BASEV" -cc gcc -cflags -O1 -o vob cmd/v > "$t/ob.log" 2>&1) & p1=$!
(cd new && VTMP=$t/on VCACHE=$t/on $noci "$NEWV" -cc gcc -cflags -O1 -o von cmd/v > "$t/on.log" 2>&1) & p2=$!
if wait $p1 && [ -x base/vob ]; then OB=$root/base/vob; else echo "base not optimised: $(tail -1 "$t/ob.log")"; fi
if wait $p2 && [ -x new/von ]; then ON=$root/new/von; else echo "new not optimised: $(tail -1 "$t/on.log")"; fi
cd new || exit 1
# test1 <compiler> <file> : 0 when it passes; the output stays in $t/o. One at a time: they share new/cmd/tools.
test1() { VTMP=$t/w VCACHE=$t/w $noci timeout 200 "$1" -silent test "$2" > "$t/o" 2>&1; }
build() { VTMP=$t/w VCACHE=$t/w $noci timeout 200 "$ON" -o "$1" cmd/v > "$t/log" 2>&1; }
echo "== each part switched off: a changed test must fail; at $SECONDS s"
python3 "$N/parts.py" --check || bad=1
for f in $T1 $T2; do test1 "$ON" "$f"; r=$?; echo "with all parts rc=$r $f"; [ $r = 0 ] || { bad=1; tail -c 1500 "$t/o"; }; done
for m in $(python3 "$N/parts.py"); do
  file=$(python3 "$N/parts.py" "$m") || { echo "MUTANT $m not made"; bad=1; continue; }
  build "$PWD/vm_$m"; r=$?; mv "$file.keep" "$file"
  [ $r = 0 ] || { echo "MUTANT $m not built: $(tail -2 "$t/log" | tr '\n' ' ')"; bad=1; continue; }
  s=; for f in $T1 $T2; do if test1 "$PWD/vm_$m" "$f"; then s="$s pass"; else s="$s FAIL"; { echo "== $m $f"; grep -aE 'assert|error|panic|value' "$t/o" | head -8; tail -c 700 "$t/o"; } >> "$RESULT/parts.detail.txt"; fi; done
  case "$s" in *FAIL*) echo "MUTANT $m killed:$s";; *) echo "MUTANT $m SURVIVED:$s"; echo "$m" >> "$t/survived";; esac
done
echo "== together with 35898-v8 and 38929-v2; at $SECONDS s"
if git apply --whitespace=nowarn "$N/35898-v8.patch" && git apply --whitespace=nowarn "$N/38929-v2.patch"; then
  if build "$PWD/vj"; then
    for f in $T1 $T2 vlib/v/tests/same_name_interface_and_sumtype/same_name_interface_and_sumtype_test.v vlib/v/tests/generics/explicit_generic_call_args_inside_generic_fn_test.v vlib/v/tests/generics/structured_generic_receiver_declaration_test.v; do
      test1 "$PWD/vj" "$f"; r=$?; echo "JOIN rc=$r $f"; [ $r = 0 ] || { bad=1; tail -c 1200 "$t/o"; }; done
  else echo "JOIN not built"; tail -5 "$t/log"; bad=1; fi
  git apply -R --whitespace=nowarn "$N/38929-v2.patch" && git apply -R --whitespace=nowarn "$N/35898-v8.patch" || { echo "JOIN not undone"; exit 1; }
else echo "JOIN does not apply"; bad=1; fi
cd "$root" || exit 1
python3 "$N/gen_v3.py" "$t/cells" > "$t/all" || { echo "PROGRAMS NOT MADE"; bad=1; }
cells() { BASEV=$OB NEWV=$ON python3 "$M/run.py" "$t/cells" "$1" "$RESULT/$2" "$3" ${4:+"$4"}; }
echo "== questions of v3 and of the review; at $SECONDS s (STILL: open, see the report)"
grep -E '^(x|y)_' "$t/all" | awk '!s[$0]++' > "$t/q"
cells "$t/q" questions 400; grep -v '^fine' "$RESULT/questions.txt"
echo "== constructs and types, the main ones first; at $SECONDS s"
{ for k in st as ar ai ba sc; do grep -E "__${k}__st$" "$t/all"; done; grep -E '^(fields|ctif|is|clofn|smart)__(ge|st|en)__(ge|en|su|se)$' "$t/all"
  for k in mp ge op en; do grep -E "__${k}__st$" "$t/all"; done; } | awk '!s[$0]++' > "$t/m"; cells "$t/m" matrix 560
grep -v '^fine\|^unsupported ' "$RESULT/matrix.txt" | head -330; grep -q '^REGRESSION' "$RESULT/questions.txt" "$RESULT/matrix.txt" && bad=1
echo "== flags; at $SECONDS s"
grep -xE '(is|smart|isfor|recv|as|sela|clofn|cloarg|ctif|fields)__(st|as)__st|x_sumgen|x_three|y_sum_as_box' "$t/all" > "$t/f"
cells "$t/f" flags 80 '-cc gcc|-no-parallel|-autofree'; grep -E '\](WRONG|[A-Z])' "$RESULT/flags.txt" | head -40
echo "== C of existing programs; at $SECONDS s"; cd "$root/new" || exit 1; mkdir -p "$RESULT/cdiff"
cp "$OB" vob # both in new/, so that they read the same vlib
one() { f=$1; k=$(echo "$f" | tr / _); d=$t/cd/$k; mkdir -p "$d/b" "$d/n"
  (VTMP=$d/b VCACHE=$d/b $noci timeout 120 ./vob -no-parallel -nocache -o "$d/b.c" "$f" > "$d/b.log" 2>&1); r1=$?
  (VTMP=$d/n VCACHE=$d/n $noci timeout 120 "$ON" -no-parallel -nocache -o "$d/n.c" "$f" > "$d/n.log" 2>&1); r2=$?
  for x in b n; do [ ! -f "$d/$x.c" ] || sed -E -i "s#$d/[bn]#DIR#g; s#/(base|new)/#/X/#g; s#\bvo[bn]\b#vX#g; s#\b[0-9a-f]{7,40}\b#HASH#g" "$d/$x.c"; done
  r=same; if [ $r1 != 0 ] || [ $r2 != 0 ]; then r="rc=$r1/$r2"; [ $r1 = $r2 ] || r="C-DIFFERS $r"
  elif ! cmp -s "$d/b.c" "$d/n.c"; then r=C-DIFFERS; diff "$d/b.c" "$d/n.c" | head -60 > "$RESULT/cdiff/$k.diff"; fi
  echo "C $r $f"; rm -f "$d/b.c" "$d/n.c"; }
export -f one; export ON
{ echo cmd/v; ls vlib/veb/csrf/csrf_test.v vlib/veb/tests/*_test.v vlib/toml/*_test.v vlib/encoding/cbor/*_test.v vlib/x/json2/*_test.v
  find vlib/v/tests -name '*_test.v' | grep -E 'named|collision|same_name|homonym|alias|sumtype|comptime|interface' | shuf --random-source=<(yes); } 2>/dev/null | awk '!s[$0]++' > "$t/cl"
timeout 150 xargs -P 4 -I{} bash -c 'one {}' < "$t/cl" > "$RESULT/cdiff.txt"
echo "listed $(wc -l < "$t/cl"), done $(wc -l < "$RESULT/cdiff.txt"): $(awk '{print $2}' "$RESULT/cdiff.txt" | sort | uniq -c | tr '\n' ' ')"; grep C-DIFFERS "$RESULT/cdiff.txt" | head -40
echo "== tests near the change; at $SECONDS s"; cd "$root" || exit 1
export VTEST_FAILED_LIST=$RESULT/near-failed.txt; : > "$VTEST_FAILED_LIST"
(cd new && $noci timeout 1500 "$ON" -silent test $NEAR > "$RESULT/near.log" 2>&1; echo "NEAR rc=$?: $NEAR"; grep -a Summary "$RESULT/near.log" | tail -1)
sort -u "$VTEST_FAILED_LIST" > near-list; unset VTEST_FAILED_LIST
while read -r f; do [ -n "$f" ] || continue; f="vlib/${f#*vlib/}"
  (cd new && $noci timeout 600 "$NEWV" -silent test "$f") > "$RESULT/near.new.log" 2>&1; rn=$?; rb=absent
  [ ! -f "base/$f" ] || { (cd base && $noci timeout 600 "$BASEV" -silent test "$f") > "$RESULT/near.base.log" 2>&1; rb=$?; }
  k=NEW; [ $rn = 0 ] && k=ONCE; [ $rn != 0 ] && [ "$rb" != 0 ] && [ "$rb" != absent ] && k=PREEXISTING; [ $k = NEW ] && bad=1
  echo "NEAR-FAIL-$k new=$rn base=$rb $f"; grep -aE 'assert|error:|panic' "$RESULT/near.new.log" | head -3 | cut -c1-220; done < near-list
[ -f "$t/survived" ] && bad=1
echo "end at $SECONDS s"; exit $bad
