#!/usr/bin/env bash
# Review of the fix of #38917: is the test able to fail, do all modes agree, siblings.
set -u
# With GITHUB_JOB set the compiler for -autofree is built without -prod; without GITHUB_ACTIONS its tests are not skipped.
export GITHUB_JOB=review; unset GITHUB_ACTIONS CI
os=${RUNNER_OS:-Linux}; root=$PWD; K=$root/revwork; mkdir -p "$K"; X=; [ "$os" = Windows ] && X=.exe
say() { echo "$*" | tee -a "$RESULT/summary-review-$os.txt"; }
v() { if [ "$1" = base ]; then echo "$BASEV"; else echo "$NEWV"; fi; }
mk() { mkdir -p "$K/$1"; cat > "$K/$1/$2"; }

mk only only_test.v <<'V'
import builtin.closure

fn test_new_lifetime_ignores_the_old_content_of_its_memory() {
	mut lifetimes := []closure.Lifetime{}
	for _ in 0 .. 4 {
		mut blocks := []voidptr{}
		for i in 0 .. 400 {
			size := 48 + (i % 20) * 16
			block := unsafe { malloc(size) }
			unsafe { vmemset(block, 0x20, size) }
			blocks << block
		}
		for block in blocks {
			unsafe { free(block) }
		}
		lifetimes << closure.new_lifetime()
	}
	assert lifetimes.len == 4
	for mut lifetime in lifetimes {
		lifetime.dispose()!
	}
}
V
# The same test, but every word of a block differs from the next one and its low 32 bits are 0 (no array flags).
mkdir -p "$K/words"; python3 - "$K/only/only_test.v" "$K/words/words_test.v" <<'P'
import sys
s=open(sys.argv[1]).read()
a="\t\t\tunsafe { vmemset(block, 0x20, size) }\n"
assert a in s
b="\t\t\tfor j in 0 .. size / 8 {\n\t\t\t\tunsafe {\n\t\t\t\t\t(&u64(block))[j] = u64(j + 1) << 32\n\t\t\t\t}\n\t\t\t}\n"
open(sys.argv[2],'w',newline='\n').write(s.replace(a,b))
P
mkdir -p "$K/full" "$K/old"; o=vlib/v/tests/autofree_closure_capture_copies_value_test.v
cp "base/$o" "$K/old/old_test.v"; { cat "base/$o"; echo; sed -n '/^fn test_new_lifetime/,$p' "$K/only/only_test.v"; } > "$K/full/full_test.v"

mk life main.v <<'V'
module main

import builtin.closure

@[heap]
struct Counter {
mut:
	n int
}

fn dirty() {
	mut blocks := []voidptr{}
	for i in 0 .. 200 {
		size := 48 + (i % 20) * 16
		block := unsafe { malloc(size) }
		for j in 0 .. size / 8 {
			unsafe {
				(&u64(block))[j] = u64(j + 1) << 32
			}
		}
		blocks << block
	}
	for block in blocks {
		unsafe { free(block) }
	}
}

fn one(mut counter Counter, round int) ! {
	mut lifetime := closure.new_lifetime()
	for frame in 0 .. 5 {
		lifetime.frame(fn [mut counter, round, frame] () {
			text := 'r${round}f${frame}'
			for k in 0 .. 20 {
				cb := fn [text, k] () int {
					return text.len + k
				}
				counter.n += cb()
			}
		})!
		lifetime.reclaim(frame % 3)!
	}
	lifetime.dispose()!
}

fn worker(id int) int {
	mut counter := &Counter{}
	for round in 0 .. 40 {
		one(mut counter, round + id) or { return -1 }
	}
	return counter.n
}

fn main() {
	mut counter := &Counter{}
	for round in 0 .. 60 {
		dirty()
		one(mut counter, round)!
	}
	println(counter.n)
	mut held := []closure.Lifetime{}
	for i in 0 .. 60 {
		dirty()
		held << closure.new_lifetime()
		if i % 10 == 0 {
			gc_collect()
		}
	}
	for pass in 0 .. 3 {
		for mut lifetime in held {
			lifetime.frame(fn [mut counter, pass] () {
				cb := fn [pass] () int {
					return pass
				}
				counter.n += cb()
			})!
		}
		gc_collect()
	}
	for mut lifetime in held {
		lifetime.dispose()!
	}
	if _ := held[0].reclaim_all() {
		println('used after dispose')
	}
	println(counter.n)
	mut threads := []thread int{}
	for id in 0 .. 4 {
		threads << spawn worker(id)
	}
	println(threads.wait())
}
V

mk layout zz_layout_test.c.v <<'V'
module closure

fn test_zz_layout() {
	at := int(__offsetof(ClosureLifetimeState, records))
	eprintln('LAYOUT int=${sizeof(int)} state=${sizeof(ClosureLifetimeState)} records@${at} frames@${__offsetof(ClosureLifetimeState, frames)} array=${sizeof(array)} offset@${__offsetof(array, offset)} flags@${__offsetof(array, flags)}')
	mut keep := []voidptr{}
	mut dirty := 0
	mut same := 0
	for _ in 0 .. 50 {
		mut blocks := []voidptr{}
		for i in 0 .. 400 {
			size := 48 + (i % 20) * 16
			block := unsafe { malloc(size) }
			unsafe { vmemset(block, 0x20, size) }
			blocks << block
		}
		for block in blocks {
			unsafe { free(block) }
		}
		p := unsafe { malloc(int(sizeof(ClosureLifetimeState))) }
		unsafe {
			a := &array(p + at)
			if a.data != nil {
				dirty++
				if u64(a.data) == u64(a.offset) {
					same++
				}
			}
		}
		keep << p
	}
	eprintln('LAYOUT of 50 states: ${dirty} got a used records array, ${same} of them have data == offset')
}
V

say "== 0. warm up"
for w in base new; do t=$SECONDS; echo 'println(1)' > "$K/a.v"; "$(v $w)" -autofree -gc none -o "$K/a$X" "$K/a.v" > "$K/warm.txt" 2>&1; say "WARM $w rc=$? $((SECONDS-t))s"; done

say "== 1. layout"
for w in base; do cp "$K/layout/zz_layout_test.c.v" $w/vlib/builtin/closure/
  for f in '-gc none' '-autofree -gc none'; do (cd $w && "$(v $w)" $f vlib/builtin/closure/zz_layout_test.c.v) > "$K/lay.txt" 2>&1; grep -a LAYOUT "$K/lay.txt" | sed "s/^/$w [$f] /" | tee -a "$RESULT/summary-review-$os.txt" ; [ -s "$K/lay.txt" ] && ! grep -q LAYOUT "$K/lay.txt" && head -c 1500 "$K/lay.txt"; done
  rm -f $w/vlib/builtin/closure/zz_layout_test.c.v; done

rate() { # label exe n
  local bad=0 i r codes=; for i in $(seq "$3"); do timeout 60 "$2" > "$K/o.txt" 2>&1 < /dev/null; r=$?; [ $r = 0 ] || { bad=$((bad+1)); codes="$codes $r"; cp "$K/o.txt" "$K/bad.txt"; }; done
  say "RATE $1: $bad of $3 runs fail${codes:+ (exit$(echo "$codes" | tr ' ' '\n' | sort -u | tr '\n' ' '))}"; [ $bad = 0 ] || { echo "--- $1" ; head -c 900 "$K/bad.txt"; } >> "$RESULT/rate-output-$os.txt"; }
say "== 2. can the tests fail? (each binary runs 40 times)"
ccs='default gcc clang'; [ "$os" = Windows ] && ccs='default gcc msvc'
for c in $ccs; do cc=; [ $c = default ] || cc="-cc $c"
  for t in only words full old; do for w in base new; do e=$K/t_${t}_${w}_$c$X
    if "$(v $w)" $cc -autofree -gc none -o "$e" "$K/$t/${t}_test.v" > "$K/cc.txt" 2>&1 && [ -f "$e" ]; then rate "$t [$c] $w" "$e" 40; else say "BUILD FAILED $t [$c] $w: $(head -c 300 "$K/cc.txt" | tr '\n' ' ')"; fi; done; done; done

say "== 3. life, every mode: exit code and output of base and new"
modes=('-gc none' '-gc boehm' '-gc boehm_leak' '-gc vgc' '-prealloc' '-nofloat' '-autofree -gc none' '-autofree -gc none -no-parallel' '-autofree -gc none -cc gcc' '-autofree -gc none -prod' '-autofree -prealloc' '-autofree -gc boehm' '-autofree -gc vgc' '-autofree -gc none -d no_builtin_arena' '-autofree -gc none -d checked_unsafe' '-autofree -gc none -d debug_malloc' '-ownership -gc none')
[ "$os" = Linux ] && modes+=('-freestanding -gc none -cc clang' '-autofree -freestanding -gc none -cc clang' '-autofree -gc none -cc clang -cflags -fsanitize=address' '-autofree -gc none -cc clang -cflags -fsanitize=undefined' '-gc none -cc clang -cflags -fsanitize=address')
for m in "${modes[@]}"; do line=
  for w in base new; do e=$K/life_$w$X; rm -f "$e"; if timeout 400 "$(v $w)" -no-retry-compilation $m -o "$e" "$K/life/main.v" > "$K/l_$w.txt" 2>&1 && [ -f "$e" ]; then
      ok=0; for i in 1 2 3 4 5 6; do timeout 100 "$e" > "$K/l_$w.txt" 2> "$K/l_$w.err" < /dev/null; r=$?; [ $r = 0 ] && ok=$((ok+1)) || lr=$r; done
      if [ $ok = 6 ]; then line="$line | $w ok 6/6 $(tr '\r\n' '  ' < "$K/l_$w.txt" | head -c 90)"; else line="$line | $w ok $ok/6, last bad exit $lr"; { echo "--- [$m] $w"; head -c 2500 "$K/l_$w.err"; } >> "$RESULT/life-output-$os.txt"; fi
    else line="$line | $w BUILD FAILED"; { echo "--- [$m] $w"; head -c 700 "$K/l_$w.txt"; } >> "$RESULT/life-output-$os.txt"; fi; done
  say "LIFE [$m]$line"; done

fnc() { awk -v n="$2" 'index($0,n"(") && /\{[ \t]*$/ {p=1} p{print} p&&/^}/{exit}' "$1"; }
if [ "$os" = Linux ]; then
  say "== 4. generated C of the two functions"
  for w in base new; do "$(v $w)" -autofree -gc none -o "$K/g_$w.c" "$K/life/main.v" > "$K/g.txt" 2>&1; for f in closure__new_closure_lifetime_state_no_lock closure__closure_lifetime_recycle_state_no_lock; do echo "// $w"; fnc "$K/g_$w.c" $f; done > "$RESULT/gen_$w.c.txt"; done
  "$NEWV" -ownership -gc none -o "$K/g_own.c" "$K/life/main.v" > "$K/g.txt" 2>&1; fnc "$K/g_own.c" closure__new_closure_lifetime_state_no_lock > "$RESULT/gen_ownership.c.txt"
  say "drops in the new function: autofree $(grep -c array__free "$RESULT/gen_new.c.txt"), ownership $(grep -c 'array__free' "$RESULT/gen_ownership.c.txt")"

  say "== 5. valgrind and MemorySanitizer"
  sudo apt-get install -y -qq valgrind > /dev/null 2>&1; valgrind --version
  for w in base new; do "$(v $w)" -cc gcc -g -autofree -gc none -o "$K/vg_$w" "$K/life/main.v" > /dev/null 2>&1
    timeout 600 valgrind --error-exitcode=9 --num-callers=8 "$K/vg_$w" > "$K/vg_$w.out" 2> "$RESULT/valgrind_$w.txt" < /dev/null; say "VALGRIND $w rc=$? $(grep -a 'ERROR SUMMARY' "$RESULT/valgrind_$w.txt" | cut -c1-90); in new_closure_lifetime_state: $(grep -ac new_closure_lifetime_state "$RESULT/valgrind_$w.txt")"; tail -c 30000 "$RESULT/valgrind_$w.txt" > "$K/vt"; head -c 30000 "$RESULT/valgrind_$w.txt" > "$K/vh"; cat "$K/vh" "$K/vt" > "$RESULT/valgrind_$w.txt"
    "$(v $w)" -cc clang -g -cflags -fsanitize=memory -autofree -gc none -o "$K/ms_$w" "$K/words/words_test.v" > "$K/ms.txt" 2>&1; timeout 100 "$K/ms_$w" > "$RESULT/msan_$w.txt" 2>&1; say "MSAN words $w rc=$?: $(grep -a -m3 '#[0-3] ' "$RESULT/msan_$w.txt" | tr '\n' ' ' | cut -c1-300)"; done

  say "== 6. siblings"
  mk tz main.c.v <<'V'
module main

import time

fn dirty() {
	mut blocks := []voidptr{}
	for i in 0 .. 256 {
		size := 16 + (i % 8) * 16
		block := unsafe { C.malloc(size) }
		for j in 0 .. size / 8 {
			unsafe {
				(&u64(block))[j] = u64(j + 1) << 32
			}
		}
		blocks << block
	}
	for block in blocks {
		unsafe { C.free(block) }
	}
}

fn main() {
	sec := i64(1_730_615_400)
	mut fields := [32]u64{}
	dirty()
	C.localtime_r(voidptr(&sec), voidptr(&fields[0]))
	println('localtime ok ${time.unix(sec).year}')
}
V
  for f in '' '-autofree'; do "$NEWV" -no-retry-compilation -freestanding -gc none -cc clang $f -o "$K/tz.c" "$K/tz/main.c.v" > "$K/tz.txt" 2>&1; { echo "// [$f]"; for n in time__c_time_intern time__c_time_get_location; do fnc "$K/tz.c" $n; done; } > "$RESULT/gen_time_${f#-}.c.txt"
    "$NEWV" -no-retry-compilation -freestanding -gc none -cc clang $f -o "$K/tz" "$K/tz/main.c.v" > "$K/tz.txt" 2>&1 || { say "SIBLING time [$f] BUILD FAILED"; head -c 1200 "$K/tz.txt"; }
    for i in 1 2 3; do TZ=America/New_York TZDIR=/usr/share/zoneinfo timeout 60 "$K/tz" > "$K/tzo.txt" 2>&1; say "SIBLING freestanding time.localtime [$f] rc=$? $(head -c 200 "$K/tzo.txt" | tr '\n' ' ')"; done; done
  mk fl main.v <<'V'
module main

import v.flat

fn main() {
	mut a := &flat.FlatAst{}
	a.intern_node_texts_range(0, 0)
	println('ok')
}
V
  timeout 600 "$NEWV" -no-retry-compilation -autofree -gc none -o "$K/fl.c" "$K/fl/main.v" > "$K/fl.txt" 2>&1; say "SIBLING flat C rc=$? $(head -c 200 "$K/fl.txt" | tr '\n' ' ')"; grep -n 'intern_text_ptr_probed(\|intern_text_ptr_cached(' "$K/fl.c" | head -4; awk '/intern_text_ptr_probed\(/ && /\{[ \t]*$/ {p=1} p{print} p&&/^}/{exit}' "$K/fl.c" > "$RESULT/gen_flat.c.txt"

  say "== 7. tests that use lifetimes, with the patch"
  cd new; for f in vlib/v/tests/fns/closure_lifetime_api_test.v vlib/v/tests/fns/closure_context_skip_unused_test.v vlib/v/tests/interfaces/interface_mut_arg_escape_test.v vlib/v/compiler_tests/ownership_temporaries_and_closure_captures_test.v vlib/v/compiler_tests/coroutines_test.v vlib/v/compiler_tests/closure_usage_and_noreturn_resolution_test.v vlib/v/compiler_tests/owned_array_borrow_storage_codegen_test.v vlib/v/compiler_tests/copy_ownership_codegen_test.v vlib/v/compiler_tests/freestanding_closures_test.v vlib/v/gen/c/closure_wasm_test.v; do
    timeout 500 "$NEWV" -silent test $f > "$K/t.txt" 2>&1; r=$?; s="$(grep -a 'Summary for all' "$K/t.txt" | cut -c1-90)"; if [ $r != 0 ]; then { echo "--- $f"; tail -c 3000 "$K/t.txt"; } >> "$RESULT/tests-output.txt"; (cd ../base && timeout 500 "$BASEV" -silent test $f > /dev/null 2>&1); s="$s; base rc=$?"; fi; say "TEST $f rc=$r $s"; done; cd ..
  say "== 8. the word test through v test, with the flags of V's CI"
  for f in '-cc clang' '-prod' '-no-parallel' '-prealloc' '-cc clang -cflags -fsanitize=address' '-cc gcc -cflags -fsanitize=undefined' '-cc clang -cflags -fsanitize=memory'; do sed '1i // vtest vflags: -autofree -gc none' "$K/words/words_test.v" > "$K/words/wordsv_test.v"; for w in base new; do timeout 300 "$(v $w)" $f -silent test "$K/words/wordsv_test.v" > "$K/t.txt" 2>&1; say "VTEST words [$f] $w rc=$?"; done; done
fi
exit 0
