#!/usr/bin/env bash
# Logs every use of the short-name constant fallback of the base compiler.
set -uo pipefail
cd "$(dirname "$NEWV")"; export VTMP=/tmp/vt VCACHE=/tmp/vc; mkdir -p $VTMP $VCACHE /tmp/cfseen /tmp/o
cat > /tmp/instr.diff <<'DIFF_END'
diff --git a/vlib/v/gen/c/cleanc.v b/vlib/v/gen/c/cleanc.v
index 02c48e4..ccc3bbf 100644
--- a/vlib/v/gen/c/cleanc.v
+++ b/vlib/v/gen/c/cleanc.v
@@ -16807,6 +16807,7 @@ fn (g &FlatGen) const_ref_name(name string) string {
 		}
 		if !name.contains('__') {
 			if unique := g.unique_const_ref_name(name) {
+				types.dbg_const_fallback('G.refname', name, g.tc.cur_module, unique, '')
 				return unique
 			}
 			return ''
@@ -16929,7 +16930,12 @@ fn (g &FlatGen) const_ref_name_from_node(node &flat.Node) string {
 		return g.const_ref_name_from_node(g.a.node(g.a.child(node, 0)))
 	}
 	if node.kind == .ident {
-		return g.const_ref_name(node.value)
+		dbg_ref := g.const_ref_name(node.value)
+		if !node.value.contains('.') && !node.value.contains('__') {
+			dbg_ctx := g.fixed_storage_ref_file_context(int(node.pos.id))
+			types.dbg_const_fallback('G.node', node.value, g.tc.cur_module, dbg_ref, if dbg_ctx.known { dbg_ctx.module } else { '?' })
+		}
+		return dbg_ref
 	}
 	if node.kind == .selector && node.children_count > 0 {
 		base := g.a.node(g.a.child(node, 0))
@@ -16990,6 +16996,7 @@ fn (g &FlatGen) const_ref_name_fast_for_collect(name string, unique_index map[st
 		}
 	}
 	if unique := unique_index[name] {
+		types.dbg_const_fallback('G.collect', name, g.tc.cur_module, unique, '')
 		return unique
 	}
 	return ''
diff --git a/vlib/v/gen/c/fn.v b/vlib/v/gen/c/fn.v
index 8dd3418..16e9614 100644
--- a/vlib/v/gen/c/fn.v
+++ b/vlib/v/gen/c/fn.v
@@ -11331,6 +11331,7 @@ fn (g &FlatGen) const_ident_type(name string) ?types.Type {
 	}
 	if key := g.tc.const_suffixes[name] {
 		if key.len > 0 {
+			if !name.contains('.') { types.dbg_const_fallback('G.identtype', name, g.tc.cur_module, key, '') }
 			if typ := g.tc.const_types[key] {
 				return typ
 			}
@@ -12065,6 +12066,7 @@ fn (g &FlatGen) const_key_for_call_target(node &flat.Node) ?string {
 	}
 	if key := g.tc.const_suffixes[name] {
 		if key.len > 0 {
+			if !name.contains('.') { types.dbg_const_fallback('G.calltarget', name, g.tc.cur_module, key, '') }
 			return key
 		}
 	}
diff --git a/vlib/v/transform/transform.v b/vlib/v/transform/transform.v
index f2536ff..e58c4ef 100644
--- a/vlib/v/transform/transform.v
+++ b/vlib/v/transform/transform.v
@@ -16235,6 +16235,7 @@ fn (t &Transformer) const_ref_matches_key_in_context(id NodeId, module_name stri
 			return true
 		}
 		if name == key { return true }
+		if (t.const_suffixes[name] or { '' }) == key { types.dbg_const_fallback('T.refmatch', name, module_name, key, file) }
 		return (t.const_suffixes[name] or { '' }) == key
 	}
 	if name == key { return true }
@@ -29480,6 +29481,15 @@ fn (mut t Transformer) transform_ident_expr(id NodeId, node Node) NodeId {
 				&& (!t.in_call_callee || !t.ident_is_direct_function_callee(node.value_text())) {
 				if key := t.const_type_key_in_context(node.value_text(), t.cur_module, t.cur_file) {
 					t.tc.clear_resolved_fn_value(id)
+					if !node.value.contains('.') {
+						mut dbg_file := int(node.pos.id)
+						for _ in 0 .. 8 {
+							dbg_site := t.a.template_call_sites[dbg_file] or { break }
+							dbg_file = int(dbg_site.id)
+						}
+						dbg_mod := if dbg_src := t.a.source_files[dbg_file] { t.tc.file_modules[dbg_src.name] or { 'main?' } } else { '?' }
+						types.dbg_const_fallback('T.ident', node.value, t.cur_module, key, dbg_mod)
+					}
 					mut const_name := key
 					if !const_name.contains('.')
 						&& t.tc.const_owner_module(const_name) in ['', 'main'] {
@@ -31502,6 +31512,7 @@ fn (t &Transformer) const_type_key(name string) ?string {
 	if name == '' || isnil(t.tc) || !t.const_selector_may_match(name) { return none }
 	if name in t.tc.const_types { return name }
 	if key := t.const_suffixes[name] {
+		if key.len > 0 && !name.contains('.') { types.dbg_const_fallback('T.key', name, t.cur_module, key, '') }
 		if key.len > 0 { return key }
 	}
 	return none
@@ -31524,6 +31535,7 @@ fn (t &Transformer) const_type_key_in_context(name string, module_name string, f
 		}
 		if key := t.const_suffixes[name] {
 			if key.len > 0 && t.tc.bare_const_key_is_visible_in_module(key, module_name) {
+				types.dbg_const_fallback('T.ctx', name, module_name, key, '')
 				return key
 			}
 		}
diff --git a/vlib/v/types/checker.v b/vlib/v/types/checker.v
index c2f9036..594dd6d 100644
--- a/vlib/v/types/checker.v
+++ b/vlib/v/types/checker.v
@@ -6663,6 +6663,7 @@ fn (tc &TypeChecker) name_names_no_sum_type(name_id u32) bool {
 fn (tc &TypeChecker) const_key_for_suffix(name string) ?string {
 	if key := tc.const_suffixes[name] {
 		if key.len > 0 {
+			if !name.contains('.') { dbg_const_fallback('K.suffix', name, tc.cur_module, key, '') }
 			return key
 		}
 	}
diff --git a/vlib/v/types/dbg_fallback.c.v b/vlib/v/types/dbg_fallback.c.v
new file mode 100644
index 0000000..a3ab85f
--- /dev/null
+++ b/vlib/v/types/dbg_fallback.c.v
@@ -0,0 +1,26 @@
+module types
+
+import os
+
+#include <execinfo.h>
+
+pub fn dbg_const_fallback(site string, name string, module_name string, key string, extra string) {
+	owner := key.all_before_last('.')
+	if owner == module_name || !key.contains('.') {
+		return
+	}
+	buffer := [14]u64{}
+	n := C.backtrace(&voidptr(&buffer[0]), 14)
+	mut line := '${site}|${name}|${module_name}|${key}|${extra}'
+	mut h := u64(14695981039346656037)
+	for ch in line {
+		h = (h ^ u64(ch)) * u64(1099511628211)
+	}
+	for i in 1 .. 5 {
+		h = (h ^ buffer[i]) * u64(1099511628211)
+	}
+	os.mkdir('/tmp/cfseen/${h.hex()}') or { return }
+	eprintln('CFALL ${line}')
+	C.backtrace_symbols_fd(&voidptr(&buffer[0]), n, 2)
+	eprintln('CFEND')
+}
DIFF_END
git apply /tmp/instr.diff || exit 1
time ./v -cc gcc -g -cflags '-O1 -no-pie -rdynamic' -o /tmp/instr cmd/v || exit 1
cp /tmp/instr ./instr; mkdir -p /tmp/log
one() { n=$(echo "$1" | tr / _); timeout 90 ./instr -no-parallel -o "/tmp/o/$n.c" "$1" > "/tmp/log/$n" 2>&1; r=$?; rm -f "/tmp/o/$n.c"; [ $r = 0 ] || echo "$r $1" >> /tmp/failed; }
export -f one
for x in cmd/v cmd/tools/vpm cmd/tools/vdoc cmd/tools/vfmt.v; do one $x; done
{ find vlib/v/tests -name '*_test.v'; find vlib cmd examples -name '*_test.v' -not -path 'vlib/v/tests/*' -not -path 'vlib/v/slow_tests/*'; ls examples/*.v cmd/tools/*.v | grep -v _test.v; } | LC_ALL=C sort -u | shuf --random-source=<(yes) > /tmp/corpus
wc -l /tmp/corpus; time timeout 1200 xargs -P 4 -I{} bash -c 'one {}' < /tmp/corpus
echo "failed: $(wc -l < /tmp/failed)"; cp /tmp/failed "$RESULT/instr-failed.txt"
cat /tmp/log/* | grep -aE '^CFALL|^CFEND|^\./instr|^/.*instr' > /tmp/all.txt; wc -l /tmp/all.txt
grep -aoE '\[0x[0-9a-f]+\]' /tmp/all.txt | tr -d '[]' | sort -u > /tmp/addrs
addr2line -f -s -e ./instr < /tmp/addrs | paste - - > /tmp/syms; paste /tmp/addrs /tmp/syms > /tmp/map
python3 - <<'P' > "$RESULT/instr-hits.txt"
import re
m={l.split('\t')[0]:l.rstrip('\n').split('\t')[1:] for l in open('/tmp/map')}
cur=None; fr=[]
for l in open('/tmp/all.txt',errors='replace'):
    if l.startswith('CFALL'): cur=l.strip(); fr=[]
    elif l.startswith('CFEND'):
        if cur: print(cur,' <= '.join(fr[1:9]),sep='\t')
        cur=None
    else:
        a=re.search(r'\[(0x[0-9a-f]+)\]',l)
        if a: s=m.get(a[1],['?','?']); fr.append(re.sub(r'^(v__)?(transform__Transformer__|gen__c__FlatGen__|c__FlatGen__|types__TypeChecker__)','',s[0])+'@'+s[1].split(' ')[0])
P
wc -l "$RESULT/instr-hits.txt"; cut -f1 "$RESULT/instr-hits.txt" | cut -d'|' -f1 | sort | uniq -c
