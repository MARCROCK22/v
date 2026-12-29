import os
import time
import cli
import regex
struct S { n int d time.Duration }
fn (s S) one() string { return os.join_path('a', 'b') + s.d.str() }
fn main() {
	mut r := regex.regex_opt('a+') or { panic(err) }
	println(r.matches_string('aaa'))
	println(cli.Command{ name: 'z' }.name)
	$for m in S.methods { println(S{}.$m()) }
	$for f in S.fields { println(f.name) }
}
