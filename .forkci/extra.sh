# 1. The fixtures of #38441 through the runner of the repository, with both compilers.
# 2. The generated C of ordinary programs: the patch must not change it.
N=$(dirname "$NEWV"); B=$(dirname "$BASEV"); O=$(mktemp -d)
F3=vlib/v/checker/tests/map_init_missing_values_err
cp "$N/$F3.vv" "$N/$F3.out" "$B/vlib/v/checker/tests/"
for d in "$B" "$N"; do
  (cd "$d" && VTEST_ONLY=map_init_missing_values_err,struct_init_array_field_with_curly_braces_err,embed_file_evaluated_but_not_used timeout 900 ./v -silent vlib/v/compiler_errors_test.v > "$O/fx-$(basename "$d")" 2>&1; echo "rc=$?" >> "$O/fx-$(basename "$d")") &
done
i=0
for p in examples/news_fetcher.v examples/json.v examples/hello_world.v examples/get_weather examples/database/orm.v examples/veb/veb_example.v examples/2048 examples/tetris cmd/tools/vcreate vlib/toml/tests/toml_test.v vlib/net/http/http_test.v vlib/x/json2/tests/json2_test.v vlib/time/time_test.v; do
  [ -e "$B/$p" ] || { echo "no $p"; continue; }
  i=$((i+1)); n=$i
  (for d in "$B" "$N"; do (cd "$B" && timeout 300 "$d/v" -o "$O/$n-$(basename "$d").c" "$p" > "$O/$n-$(basename "$d").log" 2>&1); done
   a=$O/$n-base.c; b=$O/$n-new.c
   if [ -s "$a" ] && [ -s "$b" ]; then echo "C $p: $(wc -l < "$a") lines, $(diff "$a" "$b" | grep -c '^[<>]') changed"; diff "$a" "$b" | head -12 | cut -c1-300; else echo "C $p: no output"; tail -3 "$O/$n-new.log"; fi) > "$O/$n.txt" 2>&1 &
  [ $((i % 4)) = 0 ] && wait -n
done
wait
for d in base new; do echo "=== compiler_errors_test $d"; tail -60 "$O/fx-$d"; done
cat "$O"/[0-9]*.txt
exit 0
