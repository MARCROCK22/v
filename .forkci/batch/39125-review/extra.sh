#!/usr/bin/env bash
# Review of #39125. new = master + #39116 + the change, ctl = the same tree without the change. Both are built with -prod by gcc.
# 1. review_test.v: the new rule on many texts, and on every source of vlib, cmd and examples with a `spec fn` added at the end. 2. Real programs with net.grpc,
# mcp, text.font, veb and v.gen.v: what a program built from headers prints, and what the same program built with -nocache prints. 3. A cache that ctl filled, used by new, and back.
root=$PWD; export root; clean="env -u GITHUB_JOB -u CI -u GITHUB_ACTIONS"; export clean
cp -r new ctl && sed '1,/^__PATCH__$/d' "$0" | base64 -d > change.patch && (cd ctl && git apply -R "$root/change.patch") || { echo "CTL TREE FAILED"; exit 1; }
for w in ctl new; do (cd $w && VTMP=$root/bt-$w $clean ./v -prod -cc gcc -o "$root/$w/vprod" cmd/v) > "$RESULT/build-$w.log" 2>&1 & done; wait
for w in ctl new; do [ -x $w/vprod ] || { echo "BUILD of $w FAILED"; tail -5 "$RESULT/build-$w.log"; exit 1; }; done; echo "built after $SECONDS s"
cat > new/vlib/v/modulecache/review_test.v <<'V'
module modulecache

import os
import time
import v.pref
import v.scanner

const bounded = 'spec fn bounded(x u32) bool { return x < 9 }'

// with_lifetimes is tokens_contain_spec_contracts with a lexer that reads lifetimes everywhere.
fn with_lifetimes(source string) bool {
	mut s := scanner.new_scanner(&pref.Preferences{ user_defines: ['ownership'] }, .normal)
	s.init(unsafe { nil }, source)
	mut spec := false
	mut spec_fn := false
	mut tok := s.scan()
	for tok != .eof {
		if (spec && tok == .key_interface) || (spec_fn && tok == .name) {
			return true
		}
		spec_fn = spec && tok == .key_fn
		spec = tok == .name && s.lit == 'spec'
		tok = s.scan()
	}
	return false
}

fn test_texts() {
	mut wrong := []string{}
	mut wrong_lifetimes := 0
	for text in [
		"fn f(a &'a B) &'a B { return a }\n${bounded}",
		"struct S['a] {\n\tx &'a int\n}\n\nfn f(a &'a int) S['a] {\n\treturn S['a]{ x: a }\n}\n\n${bounded}",
		"fn f(a &'a int) int {\n\tx := g['a](a)\n\treturn x\n}\n\n${bounded}",
		"const c = `'`\n${bounded}",
		'const c = `"`\n${bounded}',
		"const c = '\\''\n${bounded}",
		"const c = r'\\'\n${bounded}",
		"fn f() { println('\${g('a')} \${h['b']} \${'c \${1}'}') }\n${bounded}",
		'#flag -DX="\'"\n${bounded}',
		"#include <a.h> // it's\n${bounded}",
		'/* a /* b */ c */ ${bounded}',
		'@[inline] ${bounded}',
		'pub ${bounded}',
		'spec\nfn bounded(x u32) bool { return x < 9 }',
		'spec // a\n// b\nfn bounded(x u32) bool { return x < 9 }',
		'asm amd64 {\n\tnop\n}\n${bounded}',
		'spec interface A {}',
		'fn f() {}\r\n\r\n${bounded}\r\n',
	] {
		if !source_contains_spec_contracts('module m\n\n' + text) || !source_contains_spec_contracts('\xef\xbb\xbfmodule m\n\n' + text) {
			wrong << text
		}
		if !with_lifetimes('module m\n\n' + text) {
			wrong_lifetimes++
		}
	}
	for text in wrong {
		println('TEXT NOT FOUND:\n${text}\n--')
	}
	println('TEXTS wrong=${wrong.len}, with lifetimes read everywhere wrong=${wrong_lifetimes}')
}

fn test_every_source() {
	root := os.dir(os.dir(os.dir(os.dir(@FILE))))
	mut files := []string{}
	for d in ['vlib', 'cmd', 'examples'] {
		files << os.walk_ext(os.join_path(root, d), '.v')
		files << os.walk_ext(os.join_path(root, d), '.vsh')
	}
	mut n := 0
	mut bytes := i64(0)
	mut missed := []string{}
	mut comment := []string{}
	mut missed_lifetimes := 0
	mut real := []string{}
	mut spent := i64(0)
	for f in files {
		s := os.read_file(f) or { continue }
		n++
		bytes += s.len
		t := time.sys_mono_now()
		found := tokens_contain_spec_contracts(s)
		spent += i64(time.sys_mono_now() - t)
		if found {
			real << f
			continue
		}
		if !source_contains_spec_contracts(s + '\n\n' + bounded + '\n') {
			missed << f
		}
		if !with_lifetimes(s + '\n\n' + bounded + '\n') || with_lifetimes(s) {
			missed_lifetimes++
		}
		if source_contains_spec_contracts(s + '\n\n// see the spec\nfn review_last() {}\n') {
			comment << f
		}
	}
	println('SOURCES files=${n} bytes=${bytes} token pass ms=${spent / 1000000} with a real spec=${real.len} not found at the end=${missed.len} comment counted=${comment.len}, with lifetimes read everywhere wrong=${missed_lifetimes}')
	for name, list in {
		'real':    real
		'missed':  missed
		'comment': comment
	} {
		for f in list#[..15] {
			println('  ${name}: ${f.all_after(root)}')
		}
	}
	assert n > 3000
}
V
(cd new && $clean VTMP=$root/rt timeout 900 ./vprod -cc gcc -stats test vlib/v/modulecache/review_test.v) > "$RESULT/review_test.log" 2>&1; echo "REVIEW TEST rc=$?"; grep -aE 'TEXTS|SOURCES|^  (real|missed|comment):|error:|assert' "$RESULT/review_test.log" | head -40; grep -a -A12 'TEXT NOT FOUND' "$RESULT/review_test.log" | head -80; echo "rule checked after $SECONDS s"
mkdir -p apps/{font,mcpclient,vfmt,comment}; A=$root/apps
cat > apps/font/main.v <<'V'
module main

import os
import text.font
import text.raster

fn sum(b raster.GlyphBitmap) string {
	mut h := u32(2166136261)
	for c in b.coverage {
		h = (h ^ u32(c)) * u32(16777619)
	}
	return '${b.width}x${b.height} ${b.left} ${b.top} ${h}'
}

fn main() {
	for name in ['RobotoMono-Regular.ttf', 'Imprima-Regular.ttf', 'Graduate-Regular.ttf'] {
		data := os.read_bytes(os.join_path(os.args[1], name)) or { panic(err) }
		f := font.new_face(data) or { panic(err) }
		println('${name} ${f.num_glyphs} ${f.line_height(20)} ${f.ascent(20)} ${f.descent(20)}')
		for c in 'Agé@ '.runes() {
			gid := f.glyph_index(c)
			o := f.glyph_outline(gid) or { panic(err) }
			println('${gid} ${f.glyph_advance(gid, 33.5)} ${f.glyph_lsb(gid)} ${o.n_points()} ${o.n_contours()} ${o.x_min} ${o.y_max}')
			println(sum(f.hinted_rasterize(gid, 33.5, 0, 0, .hint_none)))
			println(sum(f.hinted_rasterize(gid, 33.5, 1, 0, .hint_grid)))
			println(sum(f.hinted_rasterize(gid, 33.5, 0, 0, .hint_bytecode)))
			b := f.bytecode_outline(gid, 17, font.default_bytecode_options()) or {
				println(err)
				continue
			}
			x0, y0, x1, y1 := b.bounds()
			println('${x0} ${y0} ${x1} ${y1}')
		}
	}
	println(font.maybe_woff_to_sfnt([u8(`w`), `O`, `F`, `F`, 1, 2]) or { err.msg().bytes() })
	r := font.compile_fea('feature liga { sub A by B; } liga;', ['.notdef', 'A', 'B']) or { panic(err) }
	println(r.gsub or { []u8{} })
	if _ := font.compile_fea('feature liga { sub A by', ['.notdef', 'A']) {
		println('compiled')
	} else {
		println(err)
	}
}
V
cat > apps/mcpclient/main.v <<'V'
module main

import mcp
import os

struct Empty {}

fn main() {
	mut c := if os.args[1] == 'http' {
		mcp.connect_http(os.args[2], mcp.ClientConfig{}) or { panic(err) }
	} else {
		mcp.connect_stdio(os.args[2], []string{}, mcp.ClientConfig{}) or { panic(err) }
	}
	r := c.initialize() or { panic(err) }
	println(r.server_info.name)
	println(r.protocol_version)
	list := c.request_message('tools/list', Empty{}) or { panic(err) }
	println(list.result)
	println(c.call_tool('echo', '{"text":"é"}') or { panic(err) })
	println(c.call_tool('count_to', '{"n":3}') or { panic(err) })
	println(c.call_tool('nothing', '{}') or {
		println(err)
		mcp.ToolResult{}
	})
	read := c.request_message('resources/read', {
		'uri': 'demo://welcome.txt'
	}) or { panic(err) }
	println(read.result)
	bad := c.request_message('completion/complete', {
		'x': 'y'
	}) or { panic(err) }
	println(bad.error.message)
	println(c.take_notifications().len)
	c.close()
}
V
cat > apps/vfmt/main.v <<'V'
module main

import v.gen.v as vgen

fn main() {
	println(vgen.format_text('module a\nfn  f( x int )int{return x+1}\n') or { err.msg() })
}
V
printf '// see the spec\nfn three() int {\n\treturn 3\n}\n\nfn main() {\n\tprintln(three().str() + [1, 2].str())\n}\n' > apps/comment/main.v
printf 'Module {\n\tname: "app"\n}\n' | tee apps/{font,mcpclient,vfmt,comment}/v.mod > /dev/null
cp -r new/examples/grpc apps/grpc; mkdir apps/mcp apps/di; cp new/examples/mcp/server.v apps/mcp/; cp new/examples/veb/di/main.v apps/di/
apps() { # <gcc|default> <port>: every program with new, built with -nocache, then into an empty cache, then from headers, then unchanged; the same with ctl
  cc=$1; port=$2; fl=; [ "$cc" = default ] || fl="-cc $cc"; d=$root/w/$cc; mkdir -p "$d"; cd "$d" || return; cp -r "$root/apps" .
  sed -i "s/50051/$port/" apps/grpc/*.v; sed -i "s/8080/$((port+1))/" apps/di/main.v
  b() { # <compiler> <program> <binary> <more flags>
    t0=$(date +%s%N); $clean VTMP=$d/tmp-$1 V3CACHE=$d/v3-$1 V3_CACHE_TRACE=1 timeout -k 5 400 "$root/$1/vprod" $fl $4 -show-timings -o "$d/$3" "$2" > "$d/log" 2>&1; r=$?
    ms=$(( ($(date +%s%N)-t0)/1000000 )); [ $r = 0 ] || { echo "NOT BUILT $cc $1 $2 $3: $(grep -aE -m3 'error|panic|undefined|unknown' "$d/log" | tr '\n' ' ' | cut -c1-400)"; cp "$d/log" "$RESULT/notbuilt-$cc-$1-$3.log"; }
    from=$(grep -aE '\.vh files:' "$d/log" | grep -aoE '/(mcp|grpc|font|v|veb)_[0-9a-f]+\.vh' | sed -E 's#/(.*)_.*#\1#' | sort -u | tr '\n' ' '); echo "BUILD $cc $1 $3 $ms ms rc=$r headers: $from; $(grep -aoE 'cache (fallback|miss: module=(mcp|grpc|font|v|veb) ).*|unchanged build cache hit' "$d/log" | cut -c1-130 | sort -u | tr '\n' ';')"; }
  mkdir -p tmp-ctl tmp-new
  for p in apps/grpc/server.v apps/grpc/client.v apps/mcp/server.v apps/mcpclient/main.v apps/font/main.v apps/di/main.v apps/vfmt/main.v; do
    n=$(echo "${p#apps/}" | sed 's/\.v$//; s#/#_#'); b new "$p" "$n.src" -nocache; b new "$p" "$n.cold"; b ctl "$p" "$n.ctlcold"
    printf '\nfn added_1() {}\n' >> "$p"; b new "$p" "$n.warm"; b ctl "$p" "$n.ctlwarm"
    b new "$p" "$n.again"; case $n in di_main|font_main) b ctl "$p" "$n.ctlagain";; esac; done
  try() { # <name> <kind>: runs the programs of one kind
    case $1 in
    grpc) ./grpc_server.$2 > srv.log 2>&1 & s=$!; sleep 1.5; timeout 40 ./grpc_client.$2 2>&1; echo "rc=$?"; kill $s; wait $s 2>/dev/null;;
    mcpstdio) timeout 60 ./mcpclient_main.$2 stdio "./mcp_server.$2" 2>&1; echo "rc=$?";;
    mcphttp) ./mcp_server.$2 --http 127.0.0.1:$((port+2)) > srv.log 2>&1 & s=$!; sleep 1.5; timeout 60 ./mcpclient_main.$2 http http://127.0.0.1:$((port+2))/mcp 2>&1; echo "rc=$?"; kill $s; wait $s 2>/dev/null;;
    font) timeout 60 ./font_main.$2 "$root/new/examples/assets/fonts" 2>&1; echo "rc=$?";;
    di) ./di_main.$2 > srv.log 2>&1 & s=$!; sleep 1.5; for u in / /users/bob /none; do curl -s -m 10 -w ' %{http_code}\n' "http://127.0.0.1:$((port+1))$u"; done; kill $s; wait $s 2>/dev/null;;
    vfmt) timeout 60 ./vfmt_main.$2 2>&1; echo "rc=$?";;
    esac | sed -E 's/[0-9]+-[0-9]+-[0-9]+T[0-9:.]+Z?/TIME/g'; }
  for x in grpc mcpstdio mcphttp font di vfmt; do for k in src cold warm again; do try $x $k > "$d/$x.$k.out" 2>&1; sleep 0.5; done
    v=same; cmp -s $x.src.out $x.cold.out && cmp -s $x.src.out $x.warm.out && cmp -s $x.src.out $x.again.out || v=DIFFERENT; echo "RUN $cc $x $v lines=$(wc -l < $x.src.out) $(tail -1 $x.src.out | cut -c1-60)"
    mkdir -p "$RESULT/out-$cc"; cp $x.*.out "$RESULT/out-$cc/"; [ $v = same ] || { diff $x.src.out $x.cold.out | head -8; diff $x.src.out $x.warm.out | head -8; diff $x.src.out $x.again.out | head -8; }; done
  # The same program twice without an edit: the comment is in the file of the program itself.
  for c in ctl new; do for i in 1 2 3; do b $c apps/comment/main.v comment.$c$i; done; done; for c in ctl new; do ./comment.${c}3; done
  # A cache that the other compiler filled.
  for o in "ctl new" "new ctl"; do set -- $o; x=mix-$1-$2; mkdir -p "$d/$x-tmp"; for c in $1 $2 $1 $2; do printf '\nfn added_%s() {}\n' $RANDOM$RANDOM >> apps/font/main.v
    $clean VTMP=$d/$x-tmp V3CACHE=$d/$x V3_CACHE_TRACE=1 timeout 400 "$root/$c/vprod" $fl -show-timings -o "$d/mixed" apps/font/main.v > "$d/log" 2>&1; r=$?
    ./mixed "$root/new/examples/assets/fonts" > mixed.out 2>&1; echo "rc=0" >> mixed.out; echo "MIXED $cc $x: $c rc=$r font from $(grep -aE '\.vh files:' "$d/log" | grep -aq '/font_' && echo header || echo source) $(cmp -s mixed.out font.src.out && echo same || echo DIFFERENT)"; done; done
}
export -f apps; mkdir w; (apps gcc 50100 > "$RESULT/apps-gcc.txt" 2>&1) & (apps default 50200 > "$RESULT/apps-default.txt" 2>&1) & wait; cat "$RESULT/apps-gcc.txt" "$RESULT/apps-default.txt"
echo "ready after $SECONDS s"; ! grep -qE 'DIFFERENT|NOT BUILT .* new ' "$RESULT"/apps-*.txt
exit $?
__PATCH__
ZGlmZiAtLWdpdCBhL3ZsaWIvdi9tb2R1bGVjYWNoZS9tb2R1bGVjYWNoZS52IGIvdmxpYi92L21vZHVsZWNhY2hlL21vZHVsZWNhY2hlLnYKaW5kZXggOTYy
ZDhlNThhY2VhNzM4OTM3ZDE1ZWEyMmNkMTkzMWZhZDc5NmY2Mi4uMjljZjFjOGNmNTJkNDlmOGNhMmJlMWMyMjBjZGRhZmQ0Zjc3MWM4YSAxMDA2NDQKLS0t
IGEvdmxpYi92L21vZHVsZWNhY2hlL21vZHVsZWNhY2hlLnYKKysrIGIvdmxpYi92L21vZHVsZWNhY2hlL21vZHVsZWNhY2hlLnYKQEAgLTc3MSw4ICs3NzEs
OCBAQCBmbiBzb3VyY2VfZmlsZV9mYWN0cyhwYXRoIHN0cmluZykgP1NvdXJjZUZpbGVGYWN0cyB7CiB9CiAKIC8vIHNvdXJjZV9maWxlX2ZhY3RzX2tpbmQg
bmFtZXMgdGhlIGZhY3RzIGluIHRoZSBtZW1vIG9mIGZpbGUgaGFzaGVzOyBpdCBjaGFuZ2VzCi0vLyB3aXRoIHRoZWlyIGVuY29kaW5nIChlbmNvZGVfc291
cmNlX2ZhY3RfbmFtZXMpLgotY29uc3Qgc291cmNlX2ZpbGVfZmFjdHNfa2luZCA9ICdmYWN0czQnCisvLyB3aXRoIHRoZWlyIGVuY29kaW5nIChlbmNvZGVf
c291cmNlX2ZhY3RfbmFtZXMpLCBhbmQgd2l0aCB0aGUgcnVsZXMgdGhhdCBmaW5kIHRoZW0uCitjb25zdCBzb3VyY2VfZmlsZV9mYWN0c19raW5kID0gJ2Zh
Y3RzNicKIAogZm4gc291cmNlX2ZpbGVfZmFjdHNfdW5jYWNoZWQocGF0aCBzdHJpbmcpIHN0cmluZyB7CiAJc291cmNlIDo9IG9zLnJlYWRfZmlsZShwYXRo
KSBvciB7IHJldHVybiAnJyB9CkBAIC05NTkxLDggKzk1OTEsOSBAQCBmbiBjX3N0cmluZ19leHByX3RleHQodmFsdWUgc3RyaW5nKSBzdHJpbmcgewogCXJl
dHVybiBvdXQuc3RyKCkKIH0KIAotLy8gQ29uc2VydmF0aXZlIGxleGljYWwgZGV0ZWN0aW9uOiBmYWxzZSBwb3NpdGl2ZXMgbWVyZWx5IGRpc2FibGUgY2Fj
aGluZy4KLS8vIERlY2xhcmF0aW9uLW9ubHkgY2FjaGUgaGVhZGVycyBjYW5ub3QgeWV0IGNhcnJ5IGluaGVyaXRlZCBjb250cmFjdCBtZXRhZGF0YS4KKy8v
IHNvdXJjZV9jb250YWluc19zcGVjX2NvbnRyYWN0cyByZXBvcnRzIHdoZXRoZXIgYHNvdXJjZWAgZGVjbGFyZXMgYSBgc3BlYyBmbmAgb3IgYQorLy8gYHNw
ZWMgaW50ZXJmYWNlYC4gU3VjaCBhIG1vZHVsZSBpcyBub3QgY2FjaGVkOiBkZWNsYXJhdGlvbi1vbmx5IGNhY2hlIGhlYWRlcnMgY2Fubm90CisvLyB5ZXQg
Y2FycnkgaW5oZXJpdGVkIGNvbnRyYWN0IG1ldGFkYXRhLgogZm4gc291cmNlX2NvbnRhaW5zX3NwZWNfY29udHJhY3RzKHNvdXJjZSBzdHJpbmcpIGJvb2wg
ewogCW11dCBvZmZzZXQgOj0gMAogCWZvciBvZmZzZXQgPCBzb3VyY2UubGVuIHsKQEAgLTk2MDcsOCArOTYwOCwzNSBAQCBmbiBzb3VyY2VfY29udGFpbnNf
c3BlY19jb250cmFjdHMoc291cmNlIHN0cmluZykgYm9vbCB7CiAJCW5leHQgOj0gc2tpcF9zaWduYXR1cmVfc3BhY2VfYW5kX2NvbW1lbnRzKHNvdXJjZSwg
b2Zmc2V0KQogCQlpZiBuZXh0IDwgc291cmNlLmxlbiAmJiAoc291cmNlW25leHQuLl0uc3RhcnRzX3dpdGgoJ2ZuJykKIAkJCXx8IHNvdXJjZVtuZXh0Li5d
LnN0YXJ0c193aXRoKCdpbnRlcmZhY2UnKSkgeworCQkJLy8gVGhlIHdvcmRzIGNhbiBhbHNvIGJlIGluIGEgY29tbWVudCAoYC8vIHNlZSB0aGUgc3BlY2Ag
YWJvdmUgYSBmdW5jdGlvbikgb3IKKwkJCS8vIGluIGEgc3RyaW5nLiBPbmx5IHRleHQgdGhhdCBoYXMgdGhlbSBpcyByZWFkIGFzIHRva2Vucy4KKwkJCXJl
dHVybiB0b2tlbnNfY29udGFpbl9zcGVjX2NvbnRyYWN0cyhzb3VyY2UpCisJCX0KKwl9CisJcmV0dXJuIGZhbHNlCit9CisKK2ZuIHRva2Vuc19jb250YWlu
X3NwZWNfY29udHJhY3RzKHNvdXJjZSBzdHJpbmcpIGJvb2wgeworCS8vIFdpdGggb3duZXJzaGlwIHRoZSBsZXhlciBrbm93cyB0aGF0IHRoZSBxdW90ZSBv
ZiBhIGxpZmV0aW1lIChgU2xvdFsnYV17fWApIHN0YXJ0cyBubyBzdHJpbmcuCisJbXV0IHMgOj0gc2Nhbm5lci5uZXdfc2Nhbm5lcigmcHJlZi5QcmVmZXJl
bmNlc3sgdXNlcl9kZWZpbmVzOiBbJ293bmVyc2hpcCddIH0sIC5ub3JtYWwpCisJcy5pbml0KHVuc2FmZSB7IG5pbCB9LCBzb3VyY2UpCisJbXV0IHRvayA6
PSBzLnNjYW4oKQorCWZvciB0b2sgIT0gLmVvZiB7CisJCWlzX3NwZWMgOj0gdG9rID09IC5uYW1lICYmIHMubGl0ID09ICdzcGVjJworCQl0b2sgPSBzLnNj
YW4oKQorCQlpZiAhaXNfc3BlYyB7CisJCQljb250aW51ZQorCQl9CisJCWlmIHRvayA9PSAua2V5X2ludGVyZmFjZSB7CiAJCQlyZXR1cm4gdHJ1ZQogCQl9
CisJCWlmIHRvayA9PSAua2V5X2ZuIHsKKwkJCS8vIEEgZnVuY3Rpb24gaGFzIGEgbmFtZSBoZXJlLiBgc3BlYyBmbiAoaW50KSBpbnRgIGlzIGEgZmllbGQg
Y2FsbGVkIGBzcGVjYC4KKwkJCXRvayA9IHMuc2NhbigpCisJCQlpZiB0b2sgPT0gLm5hbWUgeworCQkJCXJldHVybiB0cnVlCisJCQl9CisJCX0KIAl9CiAJ
cmV0dXJuIGZhbHNlCiB9Cg==
