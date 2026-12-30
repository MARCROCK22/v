#!/usr/bin/env bash
# Second review run of 38907: the patch merged with vlang/v#38153 with valid programs, and the incremental
# program cache on Linux with the two conditions that keep it off lifted in both compilers.
root=$PWD; R=$RESULT; W=$(mktemp -d); T0=$SECONDS
P=$root/new/.forkci/probes; noci="env -u GITHUB_JOB -u CI -u GITHUB_ACTIONS"
step() { echo; echo "=== $* ($((SECONDS-T0)) s)"; }
step "builds"
for t in base new; do cp -r $t "i_$t"; done; cp -r new m_new
(cd m_new && patch vlib/v/transform/expr.v < "$P/merge153.diff" && ./v -o vmerged cmd/v; echo "merged build rc=$?") > "$W/bm" 2>&1 &
for t in base new; do (cd "i_$t" && python3 -I - <<'PY' && ./v -o vinc cmd/v; echo "$t incremental build rc=$?") > "$W/b$t" 2>&1 &
p='vlib/v/driver/driver.v'; s=open(p).read()
o="&& !is_selfhost && prefs.normalized_target_os() == 'macos'\n\t// Translated body edits"
assert s.count(o) == 1
s=s.replace(o, "&& !is_selfhost\n\t// Translated body edits")
import re
s,n=re.subn(r"if require_allocator \|\| pre_tc\.has_noalloc_contracts\(\) \|\| pre_tc\.has_ffi_lifetime_contracts\(\)\s*\|\| pre_tc\.has_nosuspend_contracts\(\) \{", "if os.getenv('REVIEW_CONTRACTS') == '1' {", s)
assert n == 2, n
open(p,'w').write(s)
PY
done
wait; tail -n 6 "$W"/b*

step "merged with 38153"
one() { p=$1; d=$W/m_$p; cp -r "$P/$p" "$d"; mkdir "$d.x"; mv "$d/cmd" "$d.x/"; [ -f "$d/expect" ] && mv "$d/expect" "$d.x/"; c=$(cat "$d.x/cmd")
  (cd "$d" && V=$root/m_new/vmerged F= VTMP=$d.x VCACHE=$d.x/c bash -c "$c" > "$d.x/o" 2> "$d.x/e" < /dev/null; echo "rc=$?" >> "$d.x/rc")
  if [ -f "$d.x/expect" ] && cmp -s "$d.x/o" "$d.x/expect"; then echo "MERGED $p right"; else echo "MERGED $p $(cat "$d.x/rc") $([ -f "$d.x/expect" ] && echo WRONG)"; head -30 "$d.x/o"; head -8 "$d.x/e"; fi; }
export -f one; export W P root
printf '%s\n' p_generic_ne d13_generic_struct b04_nested c01_same c02_main_has_eq c03_two_modules d06_ref_receiver d07_sum_receiver l_crdt q01_refs q09_private_names | xargs -P 4 -I{} bash -c 'one {} > "$W/mo_{}" 2>&1'
cat "$W"/mo_*

step "incremental program cache"
IFS='|' read -ra SETS <<< '-cc gcc|-cc gcc -no-parallel'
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
  for w in base new; do for fl in "${SETS[@]}"; do
    while [ "$(jobs -rp | wc -l)" -ge 4 ]; do wait -n; done
    edit1 "$w" "$fl" "$@" > "$W/io_$1.$w.$(echo "$fl" | tr -c 'a-z\n' _)" 2>&1 &
  done; done
}
edit1() {
  w=$1; fl=$2; shift 2
  d=$W/$1.$w.$(echo "$fl" | tr -c 'a-z\n' _); mkdir -p "$d/c" "$d/src"; line="$1 [$fl] $w:"
  for s in 1 2; do
    if [ $s = 1 ]; then printf '%s\n' "$2" > "$d/src/main.v"; e=$4; else printf '%s\n' "$3" > "$d/src/main.v"; e=$5; fi
    (cd "$d" && V3CACHE=$d/c VCACHE=$d/c VTMP=$d V3_CACHE_TRACE=1 "$root/i_$w/vinc" $fl -o prog src/main.v > "log$s" 2>&1; echo "rc=$?" > "rc$s"; [ "$(cat "rc$s")" = rc=0 ] && ./prog > "out$s" 2>&1)
    got=$(tail -1 "$d/out$s" 2>/dev/null); how=$(grep -iE 'incremental|fallback|restored' "$d/log$s" | sed 's/^ *//' | cut -c1-110 | tr '\n' ',' | cut -c1-420)
    if [ "$got" = "$e" ]; then r=right; else r="WRONG(got '$got', want '$e')"; fi
    line="$line step$s $r $(cat "$d/rc$s") {$how}"
    [ "$(cat "$d/rc$s")" = rc=0 ] || head -14 "$d/log$s" | cut -c1-300
  done; echo "$line"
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
wait; cat "$W"/io_*
step end
exit 0
