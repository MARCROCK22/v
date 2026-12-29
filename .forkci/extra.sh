# The regression tests with both compilers (the base must fail), with tcc and gcc, and vfmt.
cd new
for f in vlib/v/tests/closures/mutable_option_capture_test.v vlib/v/tests/generics/generic_dump_test.v vlib/v/tests/generics/generic_for_mut_val_test.v; do
  for w in base new; do
    [ $w = base ] && V=$BASEV || V=$NEWV
    for cc in '' '-cc gcc'; do
      ( d=$(mktemp -d); VTMP=$d VCACHE=$d/c timeout 200 "$V" $cc -o "$d/t" "$f" > "$d/log" 2>&1; r=$?
        [ $r = 0 ] && { timeout 60 "$d/t" > "$d/out" 2>&1; r=$?; cat "$d/out" >> "$d/log"; }
        { echo "== $w [$cc] $f: exit $r"; [ $r = 0 ] || head -30 "$d/log"; } > "$RESULT/t_$(basename "$f")_${w}_${cc// /}.txt" ) &
    done
  done
  wait
done
cat "$RESULT"/t_*.txt > "$RESULT/tests.txt"
for f in $(git diff --name-only HEAD~1 2>/dev/null | grep '\.v$'; cat .forkci/files | grep '\.v$'); do echo "$f"; done | sort -u | while read -r f; do timeout 100 "$NEWV" fmt -verify "$f" >> "$RESULT/fmt.txt" 2>&1 && echo "fmt ok $f" >> "$RESULT/fmt.txt" || { echo "fmt BAD $f" >> "$RESULT/fmt.txt"; timeout 100 "$NEWV" fmt "$f" 2>/dev/null | diff "$f" - >> "$RESULT/fmt.txt"; }; done
cat "$RESULT/fmt.txt" | head -60
exit 0
