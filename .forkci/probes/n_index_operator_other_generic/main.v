fn show[T](value T) string {
	return 'show ${value}'
}

struct V {
	n int
}

struct P {
	n int
}

fn (p P) [] (i int) string {
	return show(p.n + i)
}

fn (a V) == (b V) bool {
	return P{a.n}[0] == P{b.n}[0]
}

fn main() {
	println(show('x'))
	versions := [V{3}, V{1}]
	println(V{1} in versions)
	println(V{2} in versions)
}
