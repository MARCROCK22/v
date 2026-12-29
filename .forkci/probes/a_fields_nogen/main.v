struct P { x int y string }
fn (p P) hello() string { return 'hi' }
fn (p P) bye(n int) string { return 'bye ${n}' }
fn main() {
	p := P{1, 'a'}
	$for f in P.fields {
		println(f.name)
		println(p.$(f.name))
	}
	$for m in P.methods {
		println(m.name)
		$if m.name == 'hello' { println(p.$m()) }
	}
}
