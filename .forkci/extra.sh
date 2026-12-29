#!/usr/bin/env bash
# Second review of 35173: existing tests, mutants, a variant with the proposed fixes, generated C, cost.
root=$PWD; R=$RESULT; export VJOBS=4; T0=$SECONDS
P=$root/new/.forkci/probes; noci="env -u GITHUB_JOB -u CI -u GITHUB_ACTIONS"
MU=vlib/v/markused/markused.v; cp "new/$MU" "$root/mu.keep"
step() { echo; echo "=== $* ($((SECONDS-T0)) s)"; }

step "all tests of vlib/v/markused, patch then base"
(cd new && $noci timeout 900 ./v -silent test vlib/v/markused > "$R/markused_new.log" 2>&1; echo "new rc=$?"; grep -aE 'FAIL|error:|Summary' "$R/markused_new.log" | head -30)
(cd base && $noci timeout 900 ./v -silent test vlib/v/markused > "$R/markused_base.log" 2>&1; echo "base rc=$?"; grep -aE 'FAIL|error:|Summary' "$R/markused_base.log" | head -10)
(cd new && $noci timeout 300 ./v test vlib/v/markused/call_helpers_test.v 2>&1 | tail -25)

step "optimized compilers, both used from base/ on the same sources"
(cd base && ./v -cc gcc -cflags -O2 -o "$root/base/vfast" cmd/v > "$R/build_b.log" 2>&1; echo "base rc=$?") &
(cd new && ./v -cc gcc -cflags -O2 -o "$root/new/vfast" cmd/v > "$R/build_n.log" 2>&1; echo "new rc=$?") &
wait
cp new/vfast base/vfasn; BH=$(base/vfast version | awk '{print $NF}'); NH=$(base/vfasn version | awk '{print $NF}'); export BH NH R root; echo "$BH $NH"

step "self-build: the compilers that the patched one builds"
(cd new && $noci ./vfast -o v2 cmd/v && $noci ./v2 -o v3 cmd/v && ./v3 run examples/hello_world.v
 for w in v2 v3; do ./$w -o "$root/$w.c" cmd/v; done; sed 's/v3/v2/g' "$root/v3.c" > "$root/v3s.c"; sed 's/v3/v2/g' "$root/v2.c" | cmp - "$root/v3s.c" && echo "C of v2 and v3 is the same")

step "variants: which of the changed tests fail without each part"
TESTS="vlib/v/markused/decl_cache_and_const_roots_test.v vlib/v/tests/comptime/comptime_call_void_test.v vlib/v/tests/comptime/comptime_for_in_default_field_value_test.v"
(cd new; for m in no_toplevel_loop no_loop_node no_default_marker no_receiver_struct no_receiver_array fixed; do
  cp "$root/mu.keep" "$MU"; python3 -I "$P/variant.py" "$MU" $m || continue
  if [ $m = fixed ]; then ./vfast -cc gcc -cflags -O1 -o vm_$m cmd/v > "$R/vm_$m.log" 2>&1; else ./vfast -o vm_$m cmd/v > "$R/vm_$m.log" 2>&1; fi || { echo "$m BUILD FAILED"; tail -20 "$R/vm_$m.log"; continue; }
  for t in $TESTS; do $noci timeout 300 ./vm_$m -silent test $t > "$R/mut.log" 2>&1; echo "MUTANT $m $(basename $t) rc=$?"; grep -aE 'assert|Left|Right|error:' "$R/mut.log" | head -3; done
done; cp "$root/mu.keep" "$MU")

step "programs of this review with the variant 'fixed'"
one() { p=$1; n=${p##*/}; d=$(mktemp -d); cp -r "$p/." "$d/"; mkdir "$d.x"; for f in cmd expect only; do [ -f "$d/$f" ] && mv "$d/$f" "$d.x/"; done
  c='"$V" $F run .'; [ -f "$d.x/cmd" ] && c=$(cat "$d.x/cmd")
  (cd "$d" && V=$root/new/vm_fixed F= VTMP=$d.x VCACHE=$d.x/c timeout 120 bash -c "$c" > "$d.x/o" 2> "$d.x/e" < /dev/null); rc=$?
  if [ -f "$d.x/expect" ]; then cmp -s "$d.x/o" "$d.x/expect" && echo "FIXED $n right" || { echo "FIXED $n WRONG rc=$rc: $(head -c 300 "$d.x/o" | tr '\n' '~') / $(head -c 500 "$d.x/e" | tr '\n' '~')"; }; else echo "FIXED $n rc=$rc $(head -c 200 "$d.x/o" | tr '\n' '~')"; fi; }
export -f one; find "$P" -mindepth 1 -maxdepth 1 -type d -not -name '*__ctl' | LC_ALL=C sort | xargs -P 4 -I{} bash -c 'one {}' | LC_ALL=C sort > "$R/fixed.txt"; grep -c right "$R/fixed.txt"; grep -v right "$R/fixed.txt"

step "with -prod"
for n in d_default d_method_params s_default e_fnvalue c_index_cbs d_const h_iface_embed_loop d_deep u_unused_default; do [ -d "$P/$n" ] || continue
  for w in base new; do d=$(mktemp -d); cp "$P/$n/main.v" "$d/"; (cd "$d" && "$root/$w/v" -prod run . > o 2> e < /dev/null; echo "PROD $n $w rc=$? $(head -c 100 o | tr '\n' '~') $(grep -m1 -a error e)"); done; done

step "generated C and pipeline stages of many programs, base against patch, same sources"
cat > "$root/cdiff.sh" <<'Y'
f=$1; k=$(echo "$f" | tr / _); d=$root/cd/$k; mkdir -p "$d"; cd "$root/base"
gen() { timeout 60 "$root/base/$1" -show-timings -o "$2" "$f" > "$2.log" 2>&1 < /dev/null; echo $? > "$2.rc"; [ -f "$2" ] && sed -i -e "s/$NH/$BH/g" -e 's/vfasn/vfast/g' "$2"; }
stage() { grep -aoE '^ *(monomorphize|finalize)' "$1" | tail -1 | tr -d ' '; }
done_() { echo "$*"; rm -f "${d:?}"/*.c "${d:?}"/*.s; exit; }
gen vfast "$d/b.c"; gen vfasn "$d/n.c"
sb=$(stage "$d/b.c.log"); sn=$(stage "$d/n.c.log"); st="[$sb>$sn]"
[ ! -f "$d/b.c" ] && [ ! -f "$d/n.c" ] && done_ "nobuild $st $f"
cmp -s "$d/b.c" "$d/n.c" && cmp -s "$d/b.c.rc" "$d/n.c.rc" && done_ "same $st $f"
sort "$d/b.c" > "$d/b.s"; sort "$d/n.c" > "$d/n.s"
cmp -s "$d/b.s" "$d/n.s" && done_ "order $st $f"
gen vfast "$d/b2.c"; cmp -s "$d/b.c" "$d/b2.c" || done_ "unstable $st $f"
fns() { grep -cE '^[A-Za-z_].*\) \{$' "$1"; }
diff "$d/b.c" "$d/n.c" | head -400 > "$R/cdiff_$k.diff"
done_ "DIFF $st $f rc=$(cat "$d/b.c.rc")/$(cat "$d/n.c.rc") lines=$(wc -l < "$d/b.c")/$(wc -l < "$d/n.c") fns=$(fns "$d/b.c")/$(fns "$d/n.c")"
Y
(cd base; ls examples/*.v; find examples cmd/tools -name '*.v' -not -name '*_test.v' -not -path '*/modules/*' | xargs grep -lE '^fn main\(' ; echo cmd/v
 find vlib -name '*_test.v' -not -path 'vlib/v/*' -not -path '*/testdata/*'
 find vlib/v/tests -name '*_test.v' -not -path '*/testdata/*') | awk '!s[$0]++' > "$root/list.txt"
wc -l < list.txt; timeout 1000 xargs -P 4 -n 1 bash "$root/cdiff.sh" < list.txt > "$R/cdiff.txt" 2>/dev/null
wc -l < "$R/cdiff.txt"; cut -d' ' -f1,2 "$R/cdiff.txt" | sort | uniq -c; grep -E '^DIFF|finalize>monomorphize' "$R/cdiff.txt" | head -60

step "programs whose C differs: run with both"
grep '^DIFF' "$R/cdiff.txt" | cut -d' ' -f3 | grep '_test.v$' | head -25 | while read -r f; do
  (cd base; $noci timeout 120 ./vfast "$f" > /dev/null 2>&1 < /dev/null; a=$?; $noci timeout 120 ./vfasn "$f" > "$R/run_n.log" 2>&1 < /dev/null; b=$?; echo "RUN $f base=$a patched=$b"; [ $a = $b ] || tail -15 "$R/run_n.log")
done

step "cost"
printf 'struct Point {\n\tx int\n\ty int\n}\n\nfn main() {\n\t$for f in Point.fields {\n\t\tprintln(f.name)\n\t}\n}\n' > base/zz_loop_only.v
printf "fn main() {\n\tfor f in ['x', 'y'] {\n\t\tprintln(f)\n\t}\n}\n" > base/zz_plain.v
cat > "$root/cost.py" <<'Y'
import os, re, resource, subprocess, time
def run(cmd):
    a = resource.getrusage(resource.RUSAGE_CHILDREN); t = time.time()
    o = subprocess.run(cmd, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, cwd='base').stdout.decode('utf8', 'replace')
    w = time.time() - t; b = resource.getrusage(resource.RUSAGE_CHILDREN)
    st = {k: float(v) for k, v in re.findall(r'^ *(markused|transform|monomorphize|finalize)[^\n]*?\s([\d.]+) ms', o, re.M)}
    return b.ru_utime + b.ru_stime - a.ru_utime - a.ru_stime, w, st.get('markused', 0), st.get('monomorphize', st.get('finalize', 0))
med = lambda l: sorted(l)[len(l) // 2]
for prog, n in (('examples/hello_world.v', 20), ('zz_plain.v', 20), ('zz_loop_only.v', 20), ('examples/toml.v', 12), ('examples/sudoku.v', 12), ('cmd/tools/vcheck-md.v', 12), ('examples/tetris/tetris.v', 8), ('cmd/v', 8), ('vlib/time/time_test.v', 8)):
    for flags in ([], ['-no-parallel']):
        res = {'vfast': [], 'vfasn': []}
        for i in range(n):
            for w in (('vfast', 'vfasn') if i % 2 else ('vfasn', 'vfast')):
                res[w].append(run(['./' + w, '-nocache', '-show-timings'] + flags + ['-o', '/tmp/cost_' + w + '.c', prog]))
        print(prog, *flags, ' | '.join(w + ': cpu %.3f min %.3f wall %.3f markused %.2fms mono/final %.2fms' % (med([x[0] for x in r]), min(x[0] for x in r), med([x[1] for x in r]), med([x[2] for x in r]), med([x[3] for x in r])) for w, r in res.items()), 'C', *[os.path.getsize('/tmp/cost_' + w + '.c') for w in res], flush=True)
Y
python3 -I "$root/cost.py"
step end
exit 0
