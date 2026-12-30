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
	return (P{a.n} + P{1}).n == (P{b.n} + P{1}).n
}

fn main() {
	versions := [V{3}, V{1}]
	println(V{1} in versions)
	println(V{2} in versions)
}
