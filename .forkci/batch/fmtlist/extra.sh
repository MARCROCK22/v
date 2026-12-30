#!/usr/bin/env bash
# `v fmt` on lists of type arguments that start with an array type; each form is run before and after the formatting.
root=$PWD; V=$BASEV; [ -x "$V" ] || V=$NEWV; mkdir -p "$RESULT/f"; o=$RESULT/summary-fmtlist.txt; "$V" version | tee "$o"
one() { n=$1; d=$RESULT/f/$n; mkdir -p "$d"; cat > "$d/main.v"; cd "$d"
  timeout 100 "$V" run main.v > run1 2>&1; r1=$?; cp main.v before.v; timeout 60 "$V" fmt -w main.v > fmt.log 2>&1; rf=$?
  timeout 100 "$V" run main.v > run2 2>&1; r2=$?
  { echo "== $n: run rc=$r1, fmt rc=$rf, run after fmt rc=$r2"; echo "-- before:"; head -6 run1; echo "-- diff:"; diff before.v main.v; echo "-- after:"; head -6 run2; } >> "$o"; cd "$root"; }
fnk='fn kind[A, B]() string {
	return A.name + " " + B.name
}
'
one call <<< "$fnk
fn main() {
	println(kind[[]int, string]())
}"
one call_second <<< "$fnk
fn main() {
	println(kind[string, []int]())
}"
one value <<< "$fnk
fn main() {
	f := kind[[]int, string]
	println(f())
}"
one value_second <<< "$fnk
fn main() {
	f := kind[string, []int]
	println(f())
}"
one value_map <<< "$fnk
fn main() {
	f := kind[map[string]int, string]
	println(f())
}"
one value_nested <<< "$fnk
fn main() {
	f := kind[[][]int, string]
	println(f())
}"
one value_fixed <<< "$fnk
fn main() {
	f := kind[[2]int, string]
	println(f())
}"
one value_one <<< 'fn kind[A]() string {
	return A.name
}

fn main() {
	f := kind[[]int]
	println(f())
}'
one method <<< 'struct Row {}

fn (r Row) kind[A, B]() string {
	return A.name + " " + B.name
}

fn main() {
	r := Row{}
	println(r.kind[[]int, string]())
	f := r.kind[[]int, string]
	println(f())
}'
one value_arg <<< "$fnk
fn call(f fn () string) string {
	return f()
}

fn main() {
	println(call(kind[[]int, string]))
}"
cat "$o"
