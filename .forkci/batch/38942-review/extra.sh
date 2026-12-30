#!/usr/bin/env bash
# Review of 38941 and 38942 (settings in the config): generated C of many programs, time, variants of the patch, unchanged test with -autofree.
source new/.forkci/config; root=$PWD; R=$RESULT; P=$root/new/.forkci/probes; T0=$SECONDS; noci="env -u GITHUB_JOB -u CI -u GITHUB_ACTIONS"
export root R P noci; step() { echo; echo "=== $* ($((SECONDS-T0)) s)"; }

step "optimized compilers"
for w in base new; do (cd "$root/$w" && $noci ./v -cc gcc -cflags -O2 -o "$root/$w/vopt" cmd/v > "$R/build_$w.log" 2>&1; echo "$w rc=$?") & done; wait
cp base/vopt base/vt1; cp new/vopt base/vt2

step "generated C of examples and tools, both compilers with the sources of the base"
mkdir -p "$root/cc"
cmpc() { p=$1; n=$(echo "$p" | tr '/.' '__'); d=$root/cc/$n; mkdir -p "$d"; cd "$root/base" || exit
  for w in vt1 vt2; do VTMP=$d/t$w VCACHE=$d/c$w timeout 170 ./$w -o "$d/$w.c" "$p" > "$d/$w.log" 2>&1; echo $? > "$d/$w.rc"
    [ -f "$d/$w.c" ] && sed -E 's#base/vt[12]#base/V#g; s/"[0-9a-f]{7}"/"HASH"/g' "$d/$w.c" > "$d/$w.n"; done
  if [ ! -f "$d/vt1.n" ] || [ ! -f "$d/vt2.n" ]; then echo "CGEN nofile $(cat "$d/vt1.rc")/$(cat "$d/vt2.rc") $p"
  elif cmp -s "$d/vt1.n" "$d/vt2.n"; then echo "CGEN same $p"
  else echo "CGEN DIFFERENT $p $(diff "$d/vt1.n" "$d/vt2.n" | grep -c '^[<>]') lines: $(diff "$d/vt1.n" "$d/vt2.n" | grep '^[<>]' | head -4 | cut -c1-160 | tr '\n' '~')"; fi
  rm -f "$d"/vt?.c "$d"/vt?.n; }
export -f cmpc
(cd base && ls -d examples/*.v cmd/tools/*.v vlib/simd/*_test.v cmd/tools/vdoc cmd/v 2>/dev/null) | xargs -P 4 -I{} bash -c 'cmpc {}' | LC_ALL=C sort > "$R/cgen.txt"
cut -d' ' -f1,2 "$R/cgen.txt" | sort | uniq -c; grep -v ' same ' "$R/cgen.txt" | head -30

step "time of the C generation (vt1 = base, vt2 = patched); vdocops = vdoc plus a type with [], []= and +"
cd base || exit 1
mkdir cmd/tools/vdocops; for f in cmd/tools/vdoc/*.v; do case $f in *_test.v) ;; *) cp "$f" cmd/tools/vdocops/;; esac; done
for f in theme document v.mod; do [ -e "cmd/tools/vdoc/$f" ] && cp -r "cmd/tools/vdoc/$f" cmd/tools/vdocops/; done
cat > cmd/tools/vdocops/zz_operators.v <<'V'
module main

struct ZzItems {
mut:
	list []int
}

fn (x ZzItems) [] (i int) int {
	return x.list[i]
}

fn (mut x ZzItems) []= (i int, value int) {
	x.list[i] = value
}

fn (a ZzItems) + (b ZzItems) ZzItems {
	return a
}
V
for p in cmd/v cmd/tools/vdoc cmd/tools/vdocops examples/hello_world.v; do n=$(echo "$p" | tr '/.' '__')
  for i in 1 2 3 4 5 6 7 8 9; do for w in 1 2; do s=$(date +%s%N)
    ./vt$w -nocache -v -o "$root/time.c" "$p" > "$root/time.log" 2>&1 || echo "FAILED $p vt$w: $(head -c 300 "$root/time.log")"
    echo $(( ($(date +%s%N) - s) / 100000 )) >> "$R/time_$n.$w"
    grep -aE 'late names|late bodies|mu bfs' "$root/time.log" | sed "s/^/$w $n /" >> "$R/stages.txt"; done; done
  echo "TIME $p base $(sort -n "$R/time_$n.1" | sed -n 5p) patched $(sort -n "$R/time_$n.2" | sed -n 5p) (tenths of ms, median of 9; all: $(sort -n "$R/time_$n.1" | tr '\n' ' ')/ $(sort -n "$R/time_$n.2" | tr '\n' ' '))"
  for s in 'mu bfs' 'late names' 'late bodies'; do for w in 1 2; do echo "STAGE $n $s vt$w $(grep "^$w $n .*$s" "$R/stages.txt" | grep -oE '[0-9]+\.[0-9]+ ms' | sort -n | awk '{a[NR]=$1} END {print a[int((NR+1)/2)]}') ms"; done; done; done
cd "$root" || exit 1

step "variants of the patch"
one() { v=$1; p=$2; n=${p##*/}; d=$(mktemp -d); mkdir "$d/s" "$d/x"; cp -r "$p/." "$d/s/"; for f in cmd expect only; do [ -f "$d/s/$f" ] && mv "$d/s/$f" "$d/x/"; done
  c='"$V" $F run .'; [ -f "$d/x/cmd" ] && c=$(cat "$d/x/cmd")
  for F in '' -nocache; do (cd "$d/s" && V=$root/tree_$v/v_$v F=$F VTMP=$d/x VCACHE=$d/x/c timeout 120 bash -c "$c" > "$d/x/o" 2> "$d/x/e" < /dev/null)
    if cmp -s "$d/x/o" "$d/x/expect"; then echo "VARIANT $v [$F] $n right"; else echo "VARIANT $v [$F] $n WRONG: $(head -c 260 "$d/x/o" | tr '\n' '~') / $(head -c 260 "$d/x/e" | tr '\n' '~')"; fi; done; }
var() { v=$1; t=$root/tree_$v; mkdir "$t"; (cd new && tar -cf - --exclude=.git .) | tar -xf - -C "$t"; cd "$t" || exit
  python3 -I - "$v" <<'PY' || { echo "VARIANT $v: edit failed"; exit; }
import sys
v = sys.argv[1]
def sub(path, old, new):
    t = open(path).read()
    assert t.count(old) == 1, (path, t.count(old))
    open(path, 'w').write(t.replace(old, new))
mu, mo = 'vlib/v/markused/markused.v', 'vlib/v/transform/monomorphize.v'
if v == 'no_pointer':
    sub(mu, ' || base is types.Pointer {', ' {')
elif v == 'no_toplevel':
    sub(mu, "\t\t\t.dump_expr {\n\t\t\t\tif child.children_count > 0 && !c.tc.suppress_dump_output {\n\t\t\t\t\tc.collect_top_level_stringification_calls(c.a.child(child, 0), cur_module,\n\t\t\t\t\t\timports, local_values, local_types, mut calls)\n\t\t\t\t}\n\t\t\t}\n", '')
elif v == 'more_types':
    sub(mu, ' || base is types.Pointer {', ' || base is types.Pointer\n\t\t\t\t|| base is types.OptionType {')
    enum = "\t\ttypes.Enum {\n\t\t\tenqueue_enum_str_method(type_name_id, cur_module, tc, mut used, mut queue)\n\t\t}\n"
    sub(mu, enum, "\t\ttypes.MultiReturn {\n\t\t\tfor item in typ.types {\n\t\t\t\tenqueue_stringified_type_dependencies(item, cur_module, tc, skipped_fields, mut used,\n\t\t\t\t\tmut queue, mut seen)\n\t\t\t}\n\t\t}\n" + enum)
elif v == 'no_fallback':
    sub(mo, "\tif name.len > 0 { return name }\n\tbase_type := *t.tc.parse_type(t.node_type(base_id))\n\tinfo := t.tc.index_operator_call_info(base_type, method) or { return '' }\n\treturn info.name\n", "\treturn name\n")
elif v == 'no_compound':
    sub(mo, "\tmut op_name := compound_assign_struct_operator_symbol(node.op) or { '' }\n", "\tmut op_name := ''\n")
else:
    sys.exit(1)
PY
  ./vopt -o "v_$v" cmd/v > "$R/vb_$v.log" 2>&1 || { echo "VARIANT $v BUILD FAILED"; tail -15 "$R/vb_$v.log"; exit; }
  for f in $TESTS; do $noci timeout 400 "./v_$v" -silent test "$f" > "$R/vt_$v.log" 2>&1; echo "VARIANT $v $(basename "$f") rc=$? $(grep -aE 'assert|error:' "$R/vt_$v.log" | head -2 | cut -c1-160 | tr '\n' '~')"; done
  find "$P" -mindepth 1 -maxdepth 1 -type d | LC_ALL=C sort | xargs -P 2 -I{} bash -c "one $v {}" | LC_ALL=C sort > "$R/variant_$v.txt"
  echo "VARIANT $v programs right: $(grep -c ' right$' "$R/variant_$v.txt")"; grep ' WRONG' "$R/variant_$v.txt" | cut -c1-420; }
export -f one var; export TESTS; for v in $VARIANTS; do bash -c "var $v" > "$R/var_$v.txt" 2>&1 & done; wait; cat "$R"/var_*.txt

step "unchanged test file with -autofree on the base"
cat > "$root/part.py" <<'PY'
import re, sys
for part in re.split(r'(?m)^(?=diff --git )', open(sys.argv[1]).read()):
    if part.startswith('diff --git a/' + sys.argv[2] + ' '):
        sys.stdout.write(part)
PY
python3 -I "$root/part.py" "$root/other-items/$ITEM/patch" "$UNCHANGED" > "$root/part.patch"
cd base || exit 1; patch -R -p1 -s < "$root/part.patch"; echo "blob of the test file: $(git hash-object "$UNCHANGED"), of the base: $BLOB"
$noci timeout 800 ./v -autofree -silent test "$UNCHANGED" > "$R/unchanged_autofree.log" 2>&1; echo "UNCHANGED -autofree $UNCHANGED rc=$?"
grep -aE '^vlib.*error:|more errors|Summary' "$R/unchanged_autofree.log" | cut -c1-170 | head -12
step end; exit 0
