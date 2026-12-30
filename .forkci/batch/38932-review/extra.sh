#!/usr/bin/env bash
# Review of 38932: which change of the patch does each new test need? Takes one change back, builds the compiler, runs the new tests and
# three programs with a type called `generic`. `ob` is the optimized master compiler inside new/: it only makes the builds faster.
root=$PWD; t=$(mktemp -d); P=$root/new/.forkci/probes; T0=$SECONDS; cp "$BASEV" new/ob; cd new || exit 1
noci="env -u GITHUB_JOB -u CI -u GITHUB_ACTIONS"
cat > "$t/mutate.py" <<'PY'
# mutate.py <change> <copy of the original> : takes one change of the patch back and prints the file.
import shutil, sys
M = {
 'text_marker': ('vlib/v/transform/monomorphize.v', "\t\treturn !t.concrete_type_name_known_id(clean_id, module_name)\n\t}\n\tshape :=", "\t\treturn true\n\t}\n\tshape :="),
 'unresolved_arg': ('vlib/v/transform/monomorphize.v', "like `C.generic`.\n\t\treturn !t.is_known_concrete_type_name_id(clean_id)", "like `C.generic`.\n\t\treturn true"),
 'stringify': ('vlib/v/transform/transform.v', "if clean_id == source_type_id('generic') { return !t.is_known_concrete_type_name_id(clean_id) }", "if clean_id == source_type_id('generic') { return true }"),
 'fn_index': ('vlib/v/gen/c/fn.v', "if node.generic_params().len == 0 {\n\t\t\t\t\tg.non_generic_fn_names_by_module", "if node.generic_params().len == 0 && !flat.source_type_query(node.typ).has(.generic_word) {\n\t\t\t\t\tg.non_generic_fn_names_by_module"),
 'markused': ('vlib/v/markused/markused.v', "\treturn node.generic_params().len > 0 || node.value.contains('[')\n", "\treturn node.generic_params().len > 0 || node.value.contains('[') || flat.source_type_query(node.typ).has(.generic_word)\n"),
}
path, new, old = M[sys.argv[1]]
s = open(path).read()
assert s.count(new) == 1, (sys.argv[1], s.count(new))
shutil.copyfile(path, sys.argv[2])
open(path, 'w').write(s.replace(new, old))
print(path)
PY
ALL='text_marker unresolved_arg stringify fn_index markused'
for m in $ALL; do f=$(python3 -I "$t/mutate.py" $m "$t/saved") || { echo "BUILD $m: not changed"; continue; }
  ./ob -o "vm_$m" cmd/v > "$t/b_$m" 2>&1; echo "BUILD $m rc=$?"; cp "$t/saved" "$f"; done
echo "built after $((SECONDS-T0)) s"
one() { m=$1; d=$t/w_$m; mkdir -p "$d/tools" "$d/tmp"; chmod 700 "$d/tools"; export VTOOLS_CACHE_DIR=$d/tools VTMP=$d/tmp VCACHE=$d/c
  T='vlib/v/tests/c_structs/c_struct_named_like_marker_test.c.v vlib/v/tests/module_named_generics/main_test.v'
  case $m in fn_index|markused) T="$T vlib/v/tests/module_named_generics/autofree_test.v";; esac
  for f in $T; do $noci timeout 200 "./vm_$m" -silent test "$f" > "$d/log" 2>&1; echo "MUTANT $m $(basename "$f") rc=$?"; done
  for p in x_gen_type x_gen_type_module m5_print; do cp -r "$P/$p" "$d/$p"; rm -f "$d/$p/expect" "$d/$p/only"; (cd "$d/$p" && timeout 60 "$root/new/vm_$m" run . > "$d/o" 2> "$d/e" < /dev/null); r=$?; cmp -s "$d/o" "$P/$p/expect" && k=right || k=WRONG; echo "MUTANT $m program $p rc=$r $k"; done; }
for m in $ALL; do while [ "$(jobs -rp | wc -l)" -ge 4 ]; do sleep 0.1; done; one $m > "$t/r_$m" 2>&1 & done; wait
for m in $ALL; do cat "$t/r_$m"; done; echo "end after $((SECONDS-T0)) s"
exit 0
