fn show[T](value T) string {
	return 'show ${value}'
}

struct V {
	n int
}

struct P {
	n int
}

fn (a P) + (b P) P {
	return P{show(a.n + b.n).all_after(' ').int()}
}

fn (a V) == (b V) bool {
	mut x := P{a.n}
	x += P{1}
	mut y := P{b.n}
	y += P{1}
	return x.n == y.n
}

fn main() {
	versions := [V{3}, V{1}]
	println(V{1} in versions)
	println(V{2} in versions)
}
