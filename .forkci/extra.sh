# The unit tests nearest to the change, four at a time. A failure runs again with the base compiler in its own checkout.
cd new; t=$(mktemp -d); export t BASEV NEWV RESULT
one() { f=$1; k=$(basename "$f"); mkdir -p "$t/$k.n" "$t/$k.b"; run="env -u GITHUB_JOB -u CI -u GITHUB_ACTIONS timeout 400"
  VTMP=$t/$k.n $run "$NEWV" -silent test "$f" > "$t/$k.log" 2>&1; n=$?; b=-
  if [ $n != 0 ]; then (cd ../base && VTMP=$t/$k.b $run "$BASEV" -silent test "$f") > "$t/$k.base.log" 2>&1; b=$?; tail -40 "$t/$k.log" > "$RESULT/unit_$k.log"; fi
  echo "UNIT new=$n base=$b $f"; }
export -f one
ls vlib/v/transform/*_test.v | grep -E '/(monomorph|generic|unchecked|declaration_caches|comptime)[a-z_0-9]*_test\.v$' | xargs -P 4 -I{} bash -c 'one {}' | sort
exit 0
