struct V {
	n int
}

fn (v V) text() string {
	return 'n${v.n}'
}

fn (a V) == (b V) bool {
	f := a.text
	g := b.text
	return f() == g()
}

fn main() {
	println(V{1} in [V{1}])
	println(V{1} in [V{2}])
}
