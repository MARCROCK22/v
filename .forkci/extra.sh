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


export ASAN_OPTIONS=detect_leaks=0
asan='-cc clang -g -cflags -fsanitize=address'
say "== 0. warm up"; for w in base new; do echo 'println(1)' > "$K/a.v"; "$(v $w)" -autofree -gc none -o "$K/a$X" "$K/a.v" > "$K/warm.txt" 2>&1; say "WARM $w rc=$?"; done

say "== 1. layout of the state and what malloc gives it"
cat > base/vlib/builtin/closure/zz_layout_test.c.v <<'V'
module closure

fn test_zz_layout() {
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
		s := unsafe { &ClosureLifetimeState(p) }
		data := u64(voidptr(s.records.data))
		offset := u64(s.records.offset)
		if data != 0 {
			dirty++
		}
		if data != 0 && data == offset {
			same++
		}
		keep << p
	}
	size_int := sizeof(int)
	size_state := sizeof(ClosureLifetimeState)
	eprintln('LAYOUT int ${size_int} state ${size_state}: of 50 states ${dirty} got used memory in records, ${same} of them with data == offset')
}
V
(cd base && "$BASEV" -gc none vlib/builtin/closure/zz_layout_test.c.v) > "$K/lay.txt" 2>&1; say "$(grep -a '^LAYOUT' "$K/lay.txt" || head -c 900 "$K/lay.txt")"; rm -f base/vlib/builtin/closure/zz_layout_test.c.v

say "== 2. ownership and AddressSanitizer, leaks off"
mk own1 main.v <<'V'
module main

import builtin.closure

fn main() {
	for _ in 0 .. 20 {
		mut lifetime := closure.new_lifetime()
		lifetime.dispose()!
	}
	mut held := []closure.Lifetime{}
	for _ in 0 .. 20 {
		held << closure.new_lifetime()
	}
	for mut lifetime in held {
		lifetime.dispose()!
	}
	println('own1 ok')
}
V
mk own2 main.v <<'V'
module main

import builtin.closure

fn main() {
	mut lifetime := closure.new_lifetime()
	for round in 0 .. 20 {
		lifetime.frame(fn [round] () {
			text := 'r${round}'
			for k in 0 .. 5 {
				cb := fn [text, k] () int {
					return text.len + k
				}
				assert cb() > 0
			}
		})!
		lifetime.reclaim(round % 3)!
	}
	lifetime.dispose()!
	println('own2 ok')
}
V
# No lifetime at all: the same capture of a string in a loop.
mk own3 main.v <<'V'
module main

fn work(round int) {
	text := 'r${round}'
	for k in 0 .. 5 {
		cb := fn [text, k] () int {
			return text.len + k
		}
		assert cb() > 0
	}
}

fn main() {
	for round in 0 .. 20 {
		work(round)
	}
	println('own3 ok')
}
V
for m in '-ownership -gc none' '-autofree -gc none' '-gc none'; do for p in own1 own2 own3 life; do for w in base new; do e=$K/x_${p}_$w; rm -f "$e"
  if "$(v $w)" -no-retry-compilation $asan $m -o "$e" "$K/$p/main.v" > "$K/x.txt" 2>&1 && [ -f "$e" ]; then timeout 200 "$e" > "$K/x.txt" 2>&1 < /dev/null; r=$?; say "ASAN $p [$m] $w rc=$r $(grep -a -m1 -o 'ERROR: AddressSanitizer: .*' "$K/x.txt" | cut -c1-70) $(grep -a -m7 -o ' in [a-zA-Z_0-9]* ' "$K/x.txt" | tr -d '\n')"; [ $r = 0 ] || { echo "--- $p [$m] $w"; head -c 5000 "$K/x.txt"; } >> "$RESULT/asan-output.txt"
  else say "ASAN $p [$m] $w BUILD FAILED $(head -c 250 "$K/x.txt" | tr '\n' ' ')"; fi; done; done; done

say "== 3. the whole test file with the word fill; ASan with leaks off and on"
mkdir -p "$K/fullw"; { cat "base/$o"; echo; sed -n '/^fn test_new_lifetime/,$p' "$K/words/words_test.v"; } > "$K/fullw/fullw_test.v"
for c in default gcc clang; do cc=; [ $c = default ] || cc="-cc $c"; for w in base new; do "$(v $w)" $cc -autofree -gc none -o "$K/fw_${c}_$w" "$K/fullw/fullw_test.v" > "$K/x.txt" 2>&1; bad=0; for i in $(seq 40); do timeout 60 "$K/fw_${c}_$w" > /dev/null 2>&1 || bad=$((bad+1)); done; say "RATE full+words [$c] $w: $bad of 40 runs fail"; done; done
for t in old full fullw words; do for w in base new; do "$(v $w)" $asan -autofree -gc none -o "$K/as_$t" "$K/$t/${t}_test.v" > "$K/x.txt" 2>&1; for l in 0 1; do ASAN_OPTIONS=detect_leaks=$l timeout 100 "$K/as_$t" > "$K/x.txt" 2>&1; say "ASANTEST $t leaks=$l $w rc=$? $(grep -a 'SUMMARY' "$K/x.txt" | cut -c1-120)"; done; done; done

say "== 4. prealloc: which lifetime loses its state"
cat > base/vlib/builtin/closure/zz_pre_test.c.v <<'V'
module closure

fn zz_check(tag string, held []Lifetime) {
	mut shown := 0
	for i in 0 .. held.len {
		l := held[i]
		if isnil(l.state) {
			eprintln('PRE ${tag} i=${i} nil state, disposed ${l.disposed}')
			shown++
		} else if l.disposed || l.state.disposed || l.state.generation != l.generation {
			eprintln('PRE ${tag} i=${i} generation ${l.generation} state ${voidptr(l.state)} generation ${l.state.generation} disposed ${l.disposed} ${l.state.disposed}')
			shown++
		}
		if shown > 3 {
			return
		}
	}
	if shown == 0 {
		eprintln('PRE ${tag} all ${held.len} fine')
	}
}

fn zz_work() {}

fn zz_run(name string, count int, before int, capture bool) {
	for _ in 0 .. before {
		mut one := new_lifetime()
		one.frame(zz_work) or { eprintln('PRE ${name} before: ${err}') }
		one.dispose() or { eprintln('PRE ${name} dispose: ${err}') }
	}
	mut held := []Lifetime{}
	for _ in 0 .. count {
		held << new_lifetime()
	}
	zz_check('${name} created', held)
	for pass in 0 .. 2 {
		for i in 0 .. held.len {
			if capture {
				held[i].frame(fn [pass] () {
					cb := fn [pass] () int {
						return pass
					}
					assert cb() == pass
				}) or {
					eprintln('PRE ${name} pass ${pass} i=${i}: ${err}')
					zz_check('${name} after error', held)
					return
				}
			} else {
				held[i].frame(zz_work) or {
					eprintln('PRE ${name} pass ${pass} i=${i}: ${err}')
					zz_check('${name} after error', held)
					return
				}
			}
		}
	}
	zz_check('${name} framed', held)
}

fn test_zz_pre() {
	zz_run('2 plain', 2, 0, false)
	zz_run('60 plain', 60, 0, false)
	zz_run('2 after reuse', 2, 3, false)
	zz_run('60 capture', 60, 0, true)
}
V
for f in '-prealloc' '-gc none'; do (cd base && "$BASEV" $f vlib/builtin/closure/zz_pre_test.c.v) > "$K/pre.txt" 2>&1; say "PREALLOC internal [$f] rc=$?"; grep -a '^PRE' "$K/pre.txt" | tee -a "$RESULT/summary-review-$os.txt"; grep -qa '^PRE' "$K/pre.txt" || head -c 1500 "$K/pre.txt"; done; rm -f base/vlib/builtin/closure/zz_pre_test.c.v
mk pre1 main.v <<'V'
module main

import builtin.closure

fn work() {}

fn main() {
	mut held := []closure.Lifetime{}
	for _ in 0 .. 3 {
		held << closure.new_lifetime()
	}
	for mut lifetime in held {
		lifetime.frame(work)!
	}
	println('pre1 ok')
}
V
mk pre2 main.v <<'V'
module main

import builtin.closure

fn work() {}

fn main() {
	mut a := closure.new_lifetime()
	mut b := closure.new_lifetime()
	a.frame(work)!
	b.frame(work)!
	a.frame(work)!
	a.dispose()!
	b.dispose()!
	println('pre2 ok')
}
V
for p in pre1 pre2 own1 own2; do for c in default gcc; do cc=; [ $c = default ] || cc="-cc $c"; "$BASEV" $cc -prealloc -o "$K/p_$p" "$K/$p/main.v" > "$K/x.txt" 2>&1; "$K/p_$p" > "$K/x.txt" 2>&1; say "PREALLOC $p [$c] base rc=$? $(head -c 160 "$K/x.txt" | tr '\n' ' ')"; done; done
"$BASEV" -prealloc -o "$RESULT/pre1.c" "$K/pre1/main.v" > /dev/null 2>&1; { fnc() { awk -v n="$2" 'index($0,n"(") && /\{[ \t]*$/ {p=1} p{print} p&&/^}/{exit}' "$1"; }; for n in 'int main' closure__new_lifetime closure__new_closure_lifetime_state closure__new_closure_lifetime_state_no_lock closure__Lifetime__ensure_state closure__Lifetime__begin_frame closure__Lifetime__end_frame closure__closure_lifetime_error prealloc_heap_begin prealloc_heap_end vcalloc_scoped_impl; do fnc "$RESULT/pre1.c" "$n"; done; } > "$RESULT/gen_pre1.c.txt"; rm -f "$RESULT/pre1.c"

say "== 5. freestanding time"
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
  for f in '' '-autofree'; do "$BASEV" -no-retry-compilation -freestanding -gc none -cc clang $f -o "$K/tz_bin" "$K/tz/main.c.v" > "$K/tz.txt" 2>&1 || { say "SIBLING time [$f] BUILD FAILED"; head -c 1200 "$K/tz.txt"; }
    for i in 1 2 3; do TZ=America/New_York TZDIR=/usr/share/zoneinfo timeout 60 "$K/tz_bin" > "$K/tzo.txt" 2>&1; say "SIBLING freestanding localtime [$f] base rc=$? $(head -c 200 "$K/tzo.txt" | tr '\n' ' ')"; done; done
exit 0
