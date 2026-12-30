#!/usr/bin/env bash
# 38936-v2: the tests near the change (NEAR in the settings), the generated C of cmd/v, tools and examples with both compilers,
# then the times of the review (cmd/v and programs with many conditions), both compilers built with -prod. The result is the one of the tests.
root=$PWD; T0=$SECONDS
near() (
# The tests near the change (NEAR in the settings) with the patched compiler; each failure runs again alone with both.
source new/.forkci/config; noci="env -u GITHUB_JOB -u CI -u GITHUB_ACTIONS"; export VJOBS=4 VTEST_HIDE_OK=1 VTEST_TIMEOUT=600
export VTEST_FAILED_LIST=$RESULT/near-failed.txt; : > "$VTEST_FAILED_LIST"
(cd new && $noci timeout 2400 "$NEWV" -silent test $NEAR > "$RESULT/near.log" 2>&1; echo "NEAR rc=$?: $NEAR"; grep -a Summary "$RESULT/near.log" | tail -1)
sort -u "$VTEST_FAILED_LIST" > near-list; unset VTEST_FAILED_LIST; bad=0
while read -r f; do [ -n "$f" ] || continue; f="vlib/${f#*vlib/}"
  (cd new && $noci timeout 600 "$NEWV" -silent test "$f") > "$RESULT/near.new.log" 2>&1; rn=$?; rb=absent
  [ ! -f "base/$f" ] || { (cd base && $noci timeout 600 "$BASEV" -silent test "$f") > "$RESULT/near.base.log" 2>&1; rb=$?; }
  k=NEW; [ $rn = 0 ] && k=ONCE; [ $rn != 0 ] && [ "$rb" != 0 ] && [ "$rb" != absent ] && k=PREEXISTING; [ $k = NEW ] && bad=1
  echo "NEAR-FAIL-$k new=$rn base=$rb $f"; grep -aE 'assert|error:|panic' "$RESULT/near.new.log" | head -3 | cut -c1-220; done < near-list
exit $bad
)
selfc() (
o=$RESULT/extra-selfc.txt; : > "$o"; d=$PWD/xc; mkdir -p "$d"
norm() { sed -E "s#$PWD/(base|new)#ROOT#g; s/[0-9a-f]{7,40}//g" "$1" > "$1.n"; }
for w in base new; do ( cd "$w"; for p in cmd/v cmd/tools/vfmt.v cmd/tools/vdoc examples/hello_world.v examples/json.v examples/tetris; do [ -e "$p" ] || continue; n=$(echo "$p" | tr '/.' '__'); VCACHE=$d/c$w VTMP=$d/t$w ./v -o "$d/$w-$n.c" "$p" > "$d/$w-$n.log" 2>&1 || echo "$w $p rc=$?" >> "$o"; done ); done
for f in "$d"/base-*.c; do n=${f##*/base-}; [ -f "$d/new-$n" ] || { echo "missing new $n" >> "$o"; continue; }; norm "$f"; norm "$d/new-$n"; if cmp -s "$f.n" "$d/new-$n.n"; then echo "same C $n $(wc -c < "$f")" >> "$o"; else echo "DIFFERENT C $n $(diff "$f.n" "$d/new-$n.n" | grep -c '^[<>]') lines" >> "$o"; diff "$f.n" "$d/new-$n.n" | head -20 >> "$o"; fi; done
cat "$o"; exit 0
)
times() (
o=$RESULT/extra-times.txt; : > "$o"; say() { echo "$*" | tee -a "$o"; }; step() { say "=== $* ($((SECONDS-T0)) s)"; }
step "both compilers with -prod"
d=$root/xt; mkdir -p "$d"
for w in base new; do (cd "$root/$w" && VTMP=$d/t VCACHE=$d/c "$BASEV" -prod -cc gcc -o "$PWD/vt" cmd/v) > "$d/$w.log" 2>&1 || { say "BUILD $w failed"; tail -5 "$d/$w.log" >> "$o"; }; done
cp "$root/base/vt" "$root/base/vt1"; cp "$root/new/vt" "$root/base/vt2"
gen() { # <folder> <conditions> <constants> <condition> : functions in files of 100
  g=$d/$1; mkdir -p "$g/shape"; { echo 'module shape'; echo; echo 'pub const size = 5'; for i in $(seq "$3"); do echo "pub const c_$i = $i"; done; } > "$g/shape/shape.v"
  { echo 'module main'; echo; echo 'const own = 5'; echo; echo 'fn main() {'; echo '	mut n := 0'; for i in $(seq "$2"); do echo "	n += f_$i(n)"; done; echo '	println(n)'; echo '}'; } > "$g/a.v"
  f=; for i in $(seq "$2"); do if [ $((i % 100)) = 1 ]; then f=$g/p_$i.v; printf 'module main\n\nimport shape\n\nfn use_%s() int {\n\treturn shape.size\n}\n\n' "$i" > "$f"; fi
    printf 'fn f_%s(n int) int {\n\t$if %s {\n\t\treturn n + 1\n\t} $else {\n\t\treturn n + 2\n\t}\n}\n\n' "$i" "$4" >> "$f"; done; printf "Module {\n\tname: 'repro'\n}\n" > "$g/v.mod"; }
gen imported_3000 3000 4000 'shape.size == 5'; gen own_3000 3000 4000 'own == 5'; gen imported_300 300 4000 'shape.size == 5'; gen imported_string_3000 3000 4000 "'a' == 'b' || shape.size < 6"
meas() { # <name> <folder to start in> <input>
  : > "$d/times"; for i in 1 2 3 4 5 6 7; do for w in vt1 vt2; do s=$(date +%s%N); (cd "$2" && VTMP=$d/t VCACHE=$d/c "$root/base/$w" -o "$d/$w.c" "$3") > "$d/$w.err" 2>&1 || echo "$w $1 failed: $(head -c 200 "$d/$w.err")" >> "$o"; echo "$w $(( ($(date +%s%N) - s) / 1000000 ))" >> "$d/times"; done; done
  for w in vt1 vt2; do say "TIME $1 $w (vt1 = base, vt2 = patched): median $(grep "^$w " "$d/times" | awk '{print $2}' | sort -n | sed -n 4p) ms of $(grep "^$w " "$d/times" | awk '{print $2}' | sort -n | tr '\n' ' ')"; done; }
meas cmd/v "$root/base" cmd/v; for g in imported_3000 own_3000 imported_300 imported_string_3000; do meas "$g" "$d/$g" .; done
step end; exit 0
)
near; rc=$?; echo "near tests done ($((SECONDS-T0)) s)"; selfc; echo "C compared ($((SECONDS-T0)) s)"; times; exit $rc
