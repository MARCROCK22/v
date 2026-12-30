#!/usr/bin/env bash
# Review of #39171, #39191 and #39192. Both compilers read the same sources (the base tree), so each difference in the C text comes from the fastc backend.
# 1. The C text of V itself and of some programs, with the compiler of the base and with the patched one. 2. V built by the patched fastc must work.
root=$PWD; clean="env -u GITHUB_JOB -u CI -u GITHUB_ACTIONS"; mkdir -p c "$RESULT/diff"
cp "$BASEV" base/vone && cp "$NEWV" base/vtwo || exit 1
cd base || exit 1; echo "compilers: $(./vone version) / $(./vtwo version)"
cgen() { n=$(echo "$1" | tr '/' '_'); for w in vone vtwo; do VTMP=$root/tmp-$n-$w; mkdir -p "$VTMP"; VTMP=$VTMP $clean timeout 300 "./$w" -b fastc -o "$root/c/$n.$w.c" "$1" > "$root/c/$n.$w.log" 2>&1; echo $? > "$root/c/$n.$w.rc"; done
  a=$root/c/$n.vone.c; b=$root/c/$n.vtwo.c; [ ! -s "$b" ] || sed -i 's/vtwo/vone/g' "$b" # the name of the compiler can be in the text
  if [ ! -s "$a" ] || [ ! -s "$b" ]; then echo "C $1: no text, base rc=$(cat "$root/c/$n.vone.rc") new rc=$(cat "$root/c/$n.vtwo.rc") $(grep -m1 -a error "$root/c/$n.vtwo.log" | cut -c1-160)"; return; fi
  diff "$a" "$b" > "$RESULT/diff/$n.diff"; d=$(grep -c '^>' "$RESULT/diff/$n.diff"); r=$(diff <(tr -d ' \t' < "$a") <(tr -d ' \t' < "$b") | grep -c '^>')
  echo "C $1: $(wc -l < "$a") lines, $d differ, $r of them not only in blanks"; [ "$r" = 0 ] || head -12 "$RESULT/diff/$n.diff" | cut -c1-240; }
echo "=== 1. C text, base against new"
export -f cgen; export root RESULT clean
printf '%s\n' cmd/v cmd/tools/vfmt.v cmd/tools/vtest.v cmd/tools/vself.v cmd/tools/vcreate/vcreate.v cmd/tools/vdoctor.v examples/hello_world.v examples/fibonacci.v examples/rule110.v examples/sudoku.v examples/primes.v examples/mini_calculator.v examples/quick_sort.v \
  | xargs -P 4 -I{} bash -c 'if [ -e "$1" ]; then cgen "$1"; else echo "C $1: not in this tree"; fi' _ {}
echo "=== 2. V that fastc built"
cat > "$root/prog.v" <<'P'
fn main() {
	a := 5
	b := [10, 20]
	values := [
		a
		-2
		b[0]
	]
	println(values)
	println([1 -2])
	println(a - -a)
}
P
for w in vone vtwo; do ( export VTMP=$root/tmp-fast-$w; mkdir -p "$VTMP"
  $clean timeout 600 ./$w -b fastc -o "fast_$w" cmd/v > "$RESULT/fast-$w.log" 2>&1 || { echo "FAST $w: not built: $(grep -m2 -a error "$RESULT/fast-$w.log" | cut -c1-200)"; exit; }
  echo "FAST $w: version: $(timeout 60 ./fast_$w version 2>&1 | head -2 | cut -c1-160)"
  echo "FAST $w: a program with the C backend: $($clean timeout 300 ./fast_$w run "$root/prog.v" 2>&1 | tail -4 | tr '\n' ' ' | cut -c1-300)"
  echo "FAST $w: the same with fastc: $($clean timeout 300 ./fast_$w -b fastc run "$root/prog.v" 2>&1 | tail -4 | tr '\n' ' ' | cut -c1-300)"
  echo "FAST $w: check of cmd/v: rc=$($clean timeout 300 ./fast_$w -check cmd/v > "$RESULT/fast-check-$w.log" 2>&1; echo $?)" ) & done; wait
exit 0
