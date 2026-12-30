fn show[T](value T) string {
	return 'show ${value}'
}

struct V {
	n int
}

struct P {
	n int
}

fn (a P) == (b P) bool {
	return show(a.n) == show(b.n)
}

fn (a V) == (b V) bool {
	return P{a.n} in [P{b.n}]
}

fn main() {
	versions := [V{3}, V{1}]
	println(V{1} in versions)
	println(V{2} in versions)
}
