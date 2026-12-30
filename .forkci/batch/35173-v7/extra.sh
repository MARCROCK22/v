#!/usr/bin/env bash
# The unit test of the patch must fail when one part of the change is taken back (the test compiles markused.v itself, so no compiler is built).
cd new || exit 1; noci="env -u GITHUB_JOB -u CI -u GITHUB_ACTIONS"; f=vlib/v/markused/markused.v; T=vlib/v/markused/decl_cache_and_const_roots_test.v; cp $f ../saved.v
run() { $noci timeout 300 "$NEWV" -silent test $T > "$RESULT/mut-$1.log" 2>&1; echo "MUTANT $1 rc=$?"; grep -aE 'assert |error:' "$RESULT/mut-$1.log" | head -3 | cut -c1-200; }
run none
python3 -I - <<'P'
s=open('vlib/v/markused/markused.v').read(); a=".struct_init, .array_init]"; assert s.count(a)==2; open('vlib/v/markused/markused.v','w').write(s.replace(a,".struct_init]"))
P
run no_array_init; cp ../saved.v $f
python3 -I - <<'P'
s=open('vlib/v/markused/markused.v').read(); a="	if !c.detect_generics {\n		c.collect_calls(node, cur_module"; assert s.count(a)==1; open('vlib/v/markused/markused.v','w').write(s.replace(a,"	if true {\n		c.collect_calls(node, cur_module"))
P
run no_default_walk; cp ../saved.v $f
"$NEWV" -o vself cmd/v 2>&1 | grep -c 'markused.v.*notice'; exit 0
