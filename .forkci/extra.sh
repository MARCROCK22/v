#!/usr/bin/env bash
# Review of 35936: the cost of the scan of the file heads, and a cache written by the base compiler.
root=$PWD; R=$RESULT
bench() {
  mkdir -p "$root/bench"; cat > "$root/bench/main.v" <<'X'
import os
import time
import v.pref

fn main() {
	mut sources := []string{}
	for f in os.walk_ext(os.args[1], '.v') {
		sources << os.read_file(f) or { continue }
	}
	mut names := []string{}
	mut t := time.new_stopwatch()
	for s in sources {
		names << pref.declared_module_in_source(s)
	}
	declared := t.elapsed().microseconds()
	mut hits := 0
	t = time.new_stopwatch()
	for i, s in sources {
		if pref.own_name_import_in_source(s, names[i]).len > 0 {
			hits++
		}
	}
	own := t.elapsed().microseconds()
	mut bytes := i64(0)
	for s in sources {
		bytes += s.len
	}
	println('${sources.len} files, ${bytes} bytes: declared ${declared} us, own_name_import ${own} us, ${hits} hits')
}
X
  (cd "$root/new" && ./v -cc gcc -cflags -O2 -o "$root/bench/bench" "$root/bench/main.v" && for i in 1 2 3; do "$root/bench/bench" "$root/new/vlib"; done) 2>&1 | sed 's/^/BENCH /'
}
oldcache() { # both compilers at the same path, one after another, with one cache folder
  p=$root/new/.forkci/probes; T=$(mktemp -d); export VCACHE=$T/c VTMP=$T/t VMODULES=$T/m; mkdir -p "$T/t" "$T/c" "$T/m"
  cp -r "$p/names_clash" "$p/ctrl" "$T/"; rm -f "$T"/*/expect "$T"/*/cmd
  cp "$root/new/v" "$T/vnew"; cp "$root/base/v" "$T/vbase"
  for w in base new base new; do
    cp -f "$T/v$w" "$T/v.tmp" && mv -f "$T/v.tmp" "$root/new/v"
    echo "OLDCACHE $w names: $(cd "$T/names_clash" && "$root/new/v" run . 2>&1 | head -2 | tr '\n' '|')"
    [ $w = new ] && echo "OLDCACHE $w ctrl: $(cd "$T/ctrl" && "$root/new/v" run . 2>&1 | head -3 | tr '\n' '|')"
  done
  mv -f "$T/vnew" "$root/new/v"
  find "$T" -name '*.vh' | sed 's|/[^/]*$||' | sort | uniq -c | sed 's/^/OLDCACHE dir /'
}
bench > "$R/bench.txt" 2>&1 # before the compiler of new/ is replaced
oldcache > "$R/oldcache.txt" 2>&1
cat "$R/bench.txt" "$R/oldcache.txt"
exit 0
