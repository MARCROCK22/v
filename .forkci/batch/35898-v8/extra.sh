#!/usr/bin/env bash
# Extra checks of version 8 for #35898 and #38925. Output: extra-Linux.log; details in dbg/, cdiff/, variants/ and near.log.
root=$PWD; w=$root/xwork; progs=$root/new/.forkci/probes; mkdir -p "$w" "$RESULT/dbg" "$RESULT/cdiff" "$RESULT/variants"
source new/.forkci/config; unset CI GITHUB_JOB GITHUB_ACTIONS; export VJOBS=4 root w progs RESULT; bad=0

cat > "$w/edit.py" <<'PY'
# edit.py <mode> : changes the sources of the patched compiler in vlib/v/transform.
import sys
T, S = 'vlib/v/transform/transform.v', 'vlib/v/transform/struct.v'
def sub(path, old, new):
    text = open(path).read()
    if text.count(old) != 1: sys.exit(f'{path}: {text.count(old)} times: {old[:80]!r}')
    open(path, 'w').write(text.replace(old, new))
mode = sys.argv[1]
name_end = '\treturn t.written_type_name_in_file(t.cur_file, id, type_id)\n'
field = '\t\t\t\t\t\tfield_typ = t.written_type_name_in_file(cur_file, t.child(node, i), field_typ)\n'
array = 't.written_type_name(id, actual_type_id)\n'
if mode == 'no-module': sub(S, '\t\tt.tc.cur_module = t.cur_module\n\t}\n\tt.clear_node_type_memo()\n\tt.active_generic_params = params\n', '\t}\n\tt.clear_node_type_memo()\n\tt.active_generic_params = params\n')
elif mode == 'no-field': sub(T, field, '\t\t\t\t\t\tfield_typ = t.normalize_field_type(raw_field_typ, owner_type)\n')
elif mode == 'no-array': sub(T, array, 'actual_type_id\n')
elif mode == 'debug':
    sub(T, name_end, '''	written := t.written_type_name_in_file(t.cur_file, id, type_id)
	if !t.cur_file.contains('vlib/') && !isnil(t.tc) {
		eprintln('DBG name node=${int(id)} copy=${int(id) >= t.a.parsed_node_count} kind=${t.node_value(id).kind} file=${t.cur_file} mod=${t.cur_module} tc=${t.tc.cur_file} tcmod=${t.tc.cur_module} ${source_type_name(type_id)} -> ${source_type_name(written)}')
	}
	return written
''')
    sub(T, field, field + '''						if !cur_file.contains('vlib/') {
							eprintln('DBG field ${source_type_name(owner_type)}.${f.value} raw=${source_type_name(raw_field_typ)} typ=${source_type_name(field_typ)}')
						}
''')
    sub(T, '''		if forwarded_return_type_is_unresolved(actual_type) { return none }
		actual_base := unalias_type(actual_type)
		if actual_base is types.Array {
			if actual_base.elem_type.source_type_id() != expected_base.elem_type.source_type_id()
''', '''		if !t.cur_file.contains('vlib/') {
			eprintln('DBG array node=${int(id)} kind=${node.kind} file=${t.cur_file} mod=${t.cur_module} tc=${t.tc.cur_file} expected=${source_type_name(expected_type_id)}|${expected_type.name()} actual=${source_type_name(actual_type_id)}|${actual_type.name()}')
		}
		if forwarded_return_type_is_unresolved(actual_type) { return none }
		actual_base := unalias_type(actual_type)
		if actual_base is types.Array {
			if actual_base.elem_type.source_type_id() != expected_base.elem_type.source_type_id()
''')
    sub(T, '''			// The sum type table has short names of every module too.
''', '''			if !t.cur_file.contains('vlib/') {
				eprintln('DBG cast node=${int(id)} file=${t.cur_file} target=${source_type_name(target_id)} sum=${t.sum_types.contains(target_id)} typ=${source_type_name(node.typ)}')
			}
			// The sum type table has short names of every module too.
''')
    sub(S, '''	clone_id := t.clone_generic_node(default_id, args)
	t.clear_node_type_memo()
	t.active_generic_params = old_params
	t.cur_file = old_file
''', '''	clone_id := t.clone_generic_node(default_id, args)
	if !t.cur_file.contains('vlib/') {
		c := t.node_value(clone_id)
		eprintln('DBG default struct=${source_type_name(struct_type_id)} node=${int(default_id)} clone=${int(clone_id)} kind=${c.kind} value=${source_type_name(c.source_value_id())} typ=${source_type_name(c.typ)} file=${t.cur_file} mod=${t.cur_module} from=${old_tc_file} frommod=${old_tc_module}')
	}
	t.clear_node_type_memo()
	t.active_generic_params = old_params
	t.cur_file = old_file
''')
    look = '\t\tfield_type_id := t.lookup_struct_field_type(node.source_value_id(), field.name) or { field.typ }\n'
    sub(S, look, look + '''		if !t.cur_file.contains('vlib/') {
			eprintln('DBG missing struct=${source_type_name(node.source_value_id())} field=${field.name} type=${source_type_name(field_type_id)} file=${t.cur_file} mod=${t.cur_module}')
		}
''')
else: sys.exit('unknown mode')
PY

echo "--- compilers without one part of version 8, and one with debug prints"
cp "$NEWV" new/vfull; built=
for m in no-module no-field no-array debug; do
  cp new/vlib/v/transform/{transform,struct}.v "$w/"; mkdir -p "$w/b-$m"
  if (cd new && python3 "$w/edit.py" $m && VTMP=$w/b-$m VCACHE=$w/b-$m ./vfull -g -nocache -o "v$m" cmd/v) > "$w/build-$m.log" 2>&1; then echo "BUILD $m ok"; [ $m = debug ] || built="$built $m"; else echo "BUILD $m FAILED"; head -20 "$w/build-$m.log"; fi
  cp "$w/transform.v" "$w/struct.v" new/vlib/v/transform/
done
run() { # <compiler> <program> : one line with the result
  p=$progs/$2; d=$w/r/$2.$1; mkdir -p "$d/src" "$d/tmp"; cp -r "$p/." "$d/src/"; rm -f "$d/src/cmd" "$d/src/expect" "$d/src/only"
  c='"$V" $F run .'; [ -f "$p/cmd" ] && c=$(cat "$p/cmd")
  (cd "$d/src" && V=$root/new/v$1 F= VTMP=$d/tmp VCACHE=$d/tmp VMODULES=$d/tmp timeout -k 5 180 bash -c "$c") > "$d/out" 2> "$d/err" < /dev/null
  k=WRONG; cmp -s "$p/expect" "$d/out" && k=right; echo "$2 $1 $k"; rm -rf "$d"; }
export -f run
ls "$progs" | grep -E '^(d_|gen_|g_arr|g_map|nested|own_default|opt_|cast_|error_|main_own|ptr_comp|cache_|m_generic|b_|sel_|f_match|f_error|mod_own)' > "$w/names"
: > "$w/pairs"; for m in full $built; do sed "s/^/$m /" "$w/names" >> "$w/pairs"; done
timeout 900 xargs -P 6 -L1 bash -c 'run "$0" "$1"' < "$w/pairs" | sort > "$RESULT/parts.txt"
awk '{print $2, $3}' "$RESULT/parts.txt" | sort | uniq -c
echo "programs that do not have the same result with all of them:"
awk '{r[$1]=r[$1] " " $2 "=" $3; n[$1]++; if ($3 == "right") g[$1]++} END {for (p in r) if (g[p] && g[p] != n[p]) print "PART " p r[p]}' "$RESULT/parts.txt" | sort

echo "--- cases that could be added to the test"
T=vlib/v/tests/same_name_interface_and_sumtype
variant() { # <name> <for selecting_mod> <for calling_mod> <for the test>
  d=vlib/v/tests/zz_$1; cp -r "new/$T" "new/$d"; f=$d/zz_$1_test.v; mv "new/$d/${T##*/}_test.v" "new/$f"
  [ -z "$2" ] || printf '\n%s\n' "$2" >> "new/$d/selecting_mod/selecting_mod.v"
  [ -z "$3" ] || printf '\n%s\n' "$3" >> "new/$d/calling_mod/calling_mod.v"
  printf '\n%s\n' "$4" >> "new/$f"
  mkdir -p base/vlib/v/tests; cp -r "new/$d" "base/$d"
  for s in base default '-cc gcc' -no-parallel; do
    c=$NEWV; r=new; fl=$s; case $s in base) c=$BASEV; r=base; fl=;; default) fl=;; esac
    (cd $r && timeout 300 "$c" $fl -silent test "$f") > "$w/variant.log" 2>&1; rc=$?; echo "VARIANT $1 [$s] rc=$rc"
    [ $rc = 0 ] || cp "$w/variant.log" "$RESULT/variants/$1.$(echo "$s" | tr -d ' ').log"
    [ $rc = 0 ] || [ "$s" = base ] || grep -aE 'assert|error:|panic|left|right' "$w/variant.log" | head -6 | cut -c1-220; done
  (cd new && ./vfull fmt -verify "$f" "$d/selecting_mod/selecting_mod.v" "$d/calling_mod/calling_mod.v") > "$w/fmt.log" 2>&1 && echo "VARIANT $1 fmt ok" || { echo "VARIANT $1 fmt:"; head -5 "$w/fmt.log"; }
  rm -r "new/$d" "base/$d"; }
rows_s='// Row is Holder for an array.
pub struct Row {
pub:
	mixed []Mixed = []Mixed{len: 2, init: Mixed{}}
}'
rows_c='// kept_types_of_rows is kept_types for the missing elements of an array.
pub fn kept_types_of_rows() bool {
	rows := []selecting_mod.Row{len: 1}
	return rows[0].mixed.len == 2 && rows[0].mixed[1] is int
}'
rows_t='fn test_the_missing_elements_keep_the_types_of_the_file_of_the_struct() {
	assert calling_mod.kept_types_of_rows()
}'
nested_s='// NestedHolder has a default with a default of a generic struct.
pub struct NestedHolder[T] {
pub:
	item  T
	inner GenericHolder[int] = GenericHolder[int]{}
}'
nested_c='// kept_types_of_nested is kept_types for a default inside another one.
pub fn kept_types_of_nested() bool {
	nested := selecting_mod.NestedHolder[string]{}
	return nested.inner.mixed.len == 2 && nested.inner.mixed[1] is int && nested.inner.value.n == 7
}'
nested_t='fn test_a_default_inside_a_default_keeps_the_types_of_its_file() {
	assert calling_mod.kept_types_of_nested()
}'
options_t="fn test_an_option_of_a_selected_sum_type_in_a_container_keeps_its_own_variants() {
	mut by_name := map[string]?Choice{}
	by_name['a'] = Choice(1)
	named := by_name['a'] or { Choice('none') }
	assert named is int
	mut values := []?Choice{len: 1}
	values[0] = Choice(2)
	value := values[0] or { Choice('none') }
	assert value is int
}"
field_t="fn test_a_field_of_a_generic_struct_keeps_the_selected_type() {
	owner := GenericOwner[string]{}
	assert owner.choice is int
	given := GenericOwner[string]{
		choice: Choice('x')
	}
	assert given.choice is string
}"
variant rows "$rows_s" "$rows_c" "$rows_t"
variant nested "$nested_s" "$nested_c" "$nested_t"
variant options '' '' "$options_t"
variant generic_field '' '' "$field_t"
variant all "$rows_s

$nested_s" "$rows_c

$nested_c" "$rows_t

$nested_t

$options_t

$field_t"

echo "--- debug prints and C of the programs that are still wrong"
known='^(alias_map_|both_variants|box_args|d_arr_aaa|d_plain_|d_withfield_|d_embed_|embed_empty|f_qualified_zero|qualified|g_arr_len_real|g_zero|gen_args|gen_closure|m_generic_array|main_own_for|main_own_generic_default|new_generic|ret_map_generic|sizeof_|str_|typeof_|usecache_forms|zero_generic)'
{ grep '^PROBE.*\[default\].*new:WRONG' "$RESULT/probes-Linux.txt" | awk '{print $2}' | grep -vE "$known"; echo main_own_generic_default; echo d_arr_bbb; echo nested_default; } | awk '!s[$0]++' | head -30 > "$w/wrong"
while read -r p; do [ -d "$progs/$p" ] || continue; d=$w/dbg/$p; mkdir -p "$d/src" "$d/tmp"; cp -r "$progs/$p/." "$d/src/"; o=$RESULT/dbg/$p
  for v in full debug; do [ -x new/v$v ] || continue; (cd "$d/src" && VTMP=$d/tmp VCACHE=$d/tmp timeout 120 "$root/new/v$v" -no-parallel -nocache -o "$d/$v.c" .) > "$d/$v.log" 2>&1 < /dev/null; done
  sed "s#$d/src/##g" "$d/debug.log" 2>/dev/null | grep -a '^DBG' | awk '!s[$0]++' | head -300 > "$o.txt"; grep -av '^DBG' "$d/full.log" | tail -5 >> "$o.txt"
  [ ! -f "$d/full.c" ] || gzip -c "$d/full.c" > "$o.c.gz"; echo "DBG $p: $(wc -l < "$o.txt") lines"; done < "$w/wrong"

echo "--- self-build"
(cd new && ./vfull -o v2 cmd/v && ./v2 run examples/hello_world.v && ./v2 -o v3 cmd/v && ./v3 run examples/hello_world.v) > "$w/self.log" 2>&1 && echo "SELFBUILD ok" || { echo "SELFBUILD FAILED"; tail -5 "$w/self.log"; bad=1; }

echo "--- the tests near the change"
export VTEST_HIDE_OK=1 VTEST_TIMEOUT=600 VTEST_FAILED_LIST=$RESULT/near-failed.txt; : > "$VTEST_FAILED_LIST"
(cd new && timeout 1500 "$NEWV" -silent test $NEAR > "$RESULT/near.log" 2>&1; echo "NEAR rc=$?: $NEAR"; grep -a Summary "$RESULT/near.log" | tail -1)
sort -u "$VTEST_FAILED_LIST" > near-list; unset VTEST_FAILED_LIST
while read -r f; do [ -n "$f" ] || continue; f="vlib/${f#*vlib/}"
  (cd new && timeout 600 "$NEWV" -silent test "$f") > "$RESULT/near.new.log" 2>&1; rn=$?; rb=absent
  [ ! -f "base/$f" ] || { (cd base && timeout 600 "$BASEV" -silent test "$f") > "$RESULT/near.base.log" 2>&1; rb=$?; }
  k=NEW; [ $rn = 0 ] && k=ONCE; [ $rn != 0 ] && [ "$rb" != 0 ] && [ "$rb" != absent ] && k=PREEXISTING; [ $k = NEW ] && bad=1
  echo "NEAR-FAIL-$k new=$rn base=$rb $f"; grep -aE 'assert|error:|panic' "$RESULT/near.new.log" | head -3 | cut -c1-220; [ $k = PREEXISTING ] && { echo "  on the base:"; grep -aE 'assert|error:|panic|timed out' "$RESULT/near.base.log" | head -3 | cut -c1-220; }; done < near-list

echo "--- C of existing programs, both compilers on the same files"
cp "$BASEV" new/ob; cp "$NEWV" new/on; cd new || exit 1
one() { f=$1; k=$(echo "$f" | tr / _); d=$w/c/$k; mkdir -p "$d/b" "$d/n"
  VTMP=$d/b VCACHE=$d/b timeout 170 ./ob -no-parallel -nocache -o "$d/b.c" "$f" > "$d/b.log" 2>&1; r1=$?
  VTMP=$d/n VCACHE=$d/n timeout 170 ./on -no-parallel -nocache -o "$d/n.c" "$f" > "$d/n.log" 2>&1; r2=$?
  for x in b n; do [ ! -f "$d/$x.c" ] || sed -E -i "s#new/o[bn]\b#new/oX#g; s#\b[0-9a-f]{7,40}\b#HASH#g; s#$d/$x#DIR#g" "$d/$x.c"; done
  r=same; [ $r1 = $r2 ] || r=DIFFERENT-RC
  if [ $r1 = 0 ] && [ $r2 = 0 ] && ! cmp -s "$d/b.c" "$d/n.c"; then r=DIFFERENT-C; diff "$d/b.c" "$d/n.c" | head -80 > "$RESULT/cdiff/$k.diff"; fi
  echo "$r rc=$r1/$r2 $f"; [ $r1 = $r2 ] || tail -5 "$d/n.log" > "$RESULT/cdiff/$k.err"; rm -f "$d/b.c" "$d/n.c"; }
export -f one
{ echo cmd/v; ls examples/*.v cmd/tools/*.v; find vlib/v/tests/generics vlib/v/tests/sumtypes vlib/v/tests/comptime vlib/v/tests/aliases vlib/json2 vlib/datatypes vlib/toml vlib/orm vlib/net/html -name '*_test.v' | grep -v testdata; } > "$w/list"
timeout 900 xargs -P 4 -I{} bash -c 'one {}' < "$w/list" | sort > "$RESULT/cdiff.txt"
echo "programs $(wc -l < "$w/list") done $(wc -l < "$RESULT/cdiff.txt")"; awk '{print $1}' "$RESULT/cdiff.txt" | sort | uniq -c; grep -v '^same' "$RESULT/cdiff.txt" | head -40; grep ' cmd/v$' "$RESULT/cdiff.txt"
exit $bad
