@[has_globals]
module main
__global counter = 0
struct S { n int m map[string]int o ?int }
fn (s S) hello(x int) string { counter++ return 'h${x}' }
fn main() {
	s := S{ n: 1 }
	$for f in S.fields { println(f.name) $if f.typ is int { println(s.$(f.name)) } $else $if f.is_option { println('opt') } }
	$for m in S.methods { println(s.$m(counter)) }
}
