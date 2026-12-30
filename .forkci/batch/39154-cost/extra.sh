#!/usr/bin/env bash
# Cost of the interface step in the walk over comparison operators: one instrumented compiler, step on and off.
cd new || exit 1; mkdir -p "$RESULT/cdiff"; t=$(mktemp -d); cp vlib/v/markused/markused.v "$t/markused.v"
python3 - <<'E' || { echo INSTRUMENT-FAILED; exit 1; }
p = 'vlib/v/markused/markused.v'; s = open(p).read()
def rep(a, b):
    global s
    assert s.count(a) == 1, (s.count(a), a); s = s.replace(a, b)
rep("""		uses_generics = collector.emitted_type_declarations_use_generics()
			|| collector.comparison_operators_use_generics(fn_decl_lists)
""", """		uses_generics = collector.emitted_type_declarations_use_generics()
		if !uses_generics {
			op_sw := time.new_stopwatch()
			uses_generics = collector.comparison_operators_use_generics(fn_decl_lists)
			eprintln('OPWALK ' + uses_generics.str() + ' us=' + op_sw.elapsed().microseconds().str())
		}
""")
rep("""	mut seen_interface_calls := map[string]bool{}
""", """	mut seen_interface_calls := map[string]bool{}
	iface_step := os.getenv('V_NO_IFACESTEP') == ''
	mut walked := 0
""")
rep("""			for method_info in c.interface_call_decl_infos(callee, info.module, fn_decl_lists, mut seen_interface_calls) {
				if !seen[int(method_info.node_id)] {
					seen[int(method_info.node_id)] = true
					pending << method_info
				}
			}
""", """			if iface_step {
				for method_info in c.interface_call_decl_infos(callee, info.module, fn_decl_lists, mut seen_interface_calls) {
					if !seen[int(method_info.node_id)] {
						seen[int(method_info.node_id)] = true
						pending << method_info
					}
				}
			}
""")
rep("""		if body.uses_generics { return true }
		mut callees := c.tc.direct_dependencies(int(info.node_id))
""", """		walked++
		if body.uses_generics {
			eprintln('OPFOUND ' + info.module + ' ' + node.value + ' walked=' + walked.str() + ' interface calls: ' + seen_interface_calls.keys().join(','))
			return true
		}
		mut callees := c.tc.direct_dependencies(int(info.node_id))
""")
rep("""				seen[int(callee_info.node_id)] = true
				pending << callee_info
			}
		}
	}
	return false
""", """				seen[int(callee_info.node_id)] = true
				pending << callee_info
			}
		}
	}
	eprintln('OPCOUNT walked=' + walked.str() + ' interface calls: ' + seen_interface_calls.keys().join(','))
	return false
""")
open(p, 'w').write(s)
E
"$NEWV" -cc gcc -cflags -O1 -o "$PWD/dbg" cmd/v || { echo DBG-BUILD-FAILED; exit 1; }
cp "$t/markused.v" vlib/v/markused/markused.v
mkdir -p "$t/gen"; body='fn main() {\n\tmut x := []int{}\n\tx << 1\n\tprintln(x)\n}\n'
printf "println('hello')\n" > "$t/gen/hello.v"; printf "$body" > "$t/gen/array.v"
for m in $(cd vlib; find . -maxdepth 3 -name '*.v' -not -name '*_test.v' -printf '%h\n' | sort -u | sed 's#^\./##; s#/#.#g' | grep -vE '^(\.|builtin|v$|v\.|.*(tests|testdata|_test|modules)|js|wasm|_|x\.async|x\.executor)'); do printf "import $m as _\n\n$body" > "$t/gen/import_$m.v"; done
one() { f=$1; k=$(echo "${f#$t/}" | tr / _); d=$t/w/$k; mkdir -p "$d/on" "$d/off"
  VTMP=$d/on VCACHE=$d/on timeout 100 "$PWD/dbg" -no-parallel -nocache -o "$d/on.c" "$f" > "$d/on.log" 2>&1; r1=$?
  V_NO_IFACESTEP=1 VTMP=$d/off VCACHE=$d/off timeout 100 "$PWD/dbg" -no-parallel -nocache -o "$d/off.c" "$f" > "$d/off.log" 2>&1; r2=$?
  r=same; [ $r1 = $r2 ] || r=DIFFERENT-RC
  if [ $r1 = 0 ] && [ $r2 = 0 ] && ! cmp -s "$d/on.c" "$d/off.c"; then r=DIFFERENT-C; diff "$d/on.c" "$d/off.c" | head -60 > "$RESULT/cdiff/$k.diff"; fi
  w1=$(grep -aE '^OP(WALK|FOUND|COUNT)' "$d/on.log" | tr '\n' ';'); w2=$(grep -aE '^OP(WALK|FOUND|COUNT)' "$d/off.log" | tr '\n' ';')
  echo "$r rc=$r1/$r2 ${f#$t/} | ${w1:-no-question} | ${w2:-no-question}"; : > "$d/on.c"; : > "$d/off.c"; }
export -f one; export t RESULT
{ ls "$t"/gen/*.v examples/*.v cmd/tools/*.v vlib/v/tests/interfaces/*_test.v; grep -rlE '^(pub )?fn \([a-z_]+ [^)]*\) (==|<) \(' vlib --include='*_test.v' | grep -v testdata; } | sort -u > "$t/list"
xargs -P 4 -I{} bash -c 'one {}' < "$t/list" | sort > "$RESULT/walk.txt"
echo "programs $(wc -l < "$t/list") done $(wc -l < "$RESULT/walk.txt")"; awk '{print $1}' "$RESULT/walk.txt" | sort | uniq -c
python3 - "$RESULT/walk.txt" <<'E'
import re, sys
rows = [l.rstrip('\n').split(' | ') for l in open(sys.argv[1])]
us = lambda t: int(re.search(r'us=(\d+)', t).group(1)); asked = [r for r in rows if 'OPWALK' in r[1] and 'OPWALK' in r[2]]
print('walk done', len(asked), 'of', len(rows), '| decision true: on', sum('OPWALK true' in r[1] for r in rows), 'off', sum('OPWALK true' in r[2] for r in rows))
for r in rows:
    if ('OPWALK true' in r[1]) != ('OPWALK true' in r[2]): print('CHANGED', ' | '.join(r)[:500])
for n, i in (('on', 1), ('off', 2)):
    v = sorted(us(r[i]) for r in asked); w = sum(int(re.search(r'walked=(\d+)', r[i]).group(1)) for r in asked)
    print('step', n, 'us: median', v[len(v) // 2], '90%', v[len(v) * 9 // 10], 'max', v[-1], 'sum', sum(v), '| bodies', w)
print('with an interface call:', sum(bool(re.search(r'interface calls: \w', r[1])) for r in asked))
for r in sorted(asked, key=lambda r: us(r[2]) - us(r[1]))[:10]: print('SLOWER', us(r[1]) - us(r[2]), 'us', ' | '.join(r)[:420])
E
exit 0
