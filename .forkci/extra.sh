#!/usr/bin/env bash
# Review of 38907 on macOS: the incremental program cache lowers only the functions that changed, with a
# used set that holds only their names. Each case builds a program, edits it and builds it again.
root=$PWD; W=$(mktemp -d)
OP='struct Command {
	n int
}

fn (a Command) == (b Command) bool {
	return a.n % 10 == b.n % 10
}

struct App {
	cmd Command
}
'
OPH='struct Command {
	n int
}

fn last(n int) int {
	return n % 10
}

fn (a Command) == (b Command) bool {
	return last(a.n) == last(b.n)
}

struct App {
	cmd Command
}
'
FOR='	x, y := App{Command{2}}, App{Command{12}}
	$for f in App.fields {
		println(x.$(f.name) == y.$(f.name))
	}'
edit() { # <case> <v1> <v2> <expected last line of v1> <expected last line of v2>
  for w in base new; do for fl in "" "-cc cc" "-cc clang"; do
    d=$W/$1.$w.$(echo "$fl" | tr -c 'a-z\n' _); mkdir -p "$d/c" "$d/src"; line="$1 [$fl] $w:"
    for s in 1 2; do
      if [ $s = 1 ]; then printf '%s\n' "$2" > "$d/src/main.v"; e=$4; else printf '%s\n' "$3" > "$d/src/main.v"; e=$5; fi
      (cd "$d" && V3CACHE=$d/c VCACHE=$d/c VTMP=$d V3_CACHE_TRACE=1 "$root/$w/v" $fl -o prog src/main.v > "log$s" 2>&1; echo "rc=$?" > "rc$s"; [ "$(cat "rc$s")" = rc=0 ] && ./prog > "out$s" 2>&1)
      got=$(tail -1 "$d/out$s" 2>/dev/null); how=$(grep -oE 'incremental cache stamp hit|incremental cache miss|fallback: reason=.*|executable restored' "$d/log$s" | tr '\n' ',' | cut -c1-200)
      if [ "$got" = "$e" ]; then r=right; else r="WRONG(got '$got', want '$e')"; fi
      line="$line step$s $r $(cat "$d/rc$s") {$how}"
      [ "$(cat "$d/rc$s")" = rc=0 ] || grep -v '^  V3' "$d/log$s" | head -12
    done; echo "$line"
  done; done
}
edit s1_new_for "$OP
fn main() {
	println(App{Command{1}}.cmd.n)
}" "$OP
fn main() {
$FOR
}" 1 true
edit s2_new_in "$OP
fn main() {
	println(App{Command{1}}.cmd.n)
}" "$OP
fn main() {
	println(Command{12} in [Command{2}])
}" 1 true
edit s3_used_elsewhere "$OP
fn used() bool {
	return Command{1} == Command{11}
}

fn main() {
	println(used())
}" "$OP
fn used() bool {
	return Command{1} == Command{11}
}

fn main() {
	_ = used()
$FOR
}" true true
edit s4_edit_plain_comparison "$OP
fn check(a Command, b Command) bool {
	println('one')
	return a == b
}

fn main() {
	println(check(Command{2}, Command{12}))
}" "$OP
fn check(a Command, b Command) bool {
	println('two')
	return a == b
}

fn main() {
	println(check(Command{2}, Command{12}))
}" true true
edit s5_new_for_helper "$OPH
fn main() {
	println(App{Command{1}}.cmd.n)
}" "$OPH
fn main() {
$FOR
}" 1 true
edit s6_edit_operator "$OP
fn main() {
$FOR
}" "$(printf '%s' "$OP" | sed 's/% 10/% 7/g')
fn main() {
$FOR
}" true false
edit s7_edit_main_with_for "$OP
fn main() {
$FOR
}" "$OP
fn main() {
	println('two')
$FOR
}" true true
edit s8_edit_nested_struct "$OP
fn check(a App, b App) bool {
	println('one')
	return a == b
}

fn main() {
	println(check(App{Command{2}}, App{Command{12}}))
}" "$OP
fn check(a App, b App) bool {
	println('two')
	return a == b
}

fn main() {
	println(check(App{Command{2}}, App{Command{12}}))
}" true true
exit 0
