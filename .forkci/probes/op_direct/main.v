fn show[T](value T) string {
	return 'show ${value}'
}

struct V {
	n int
}

fn (a V) == (b V) bool {
	return show(a.n) == show(b.n)
}

fn main() {
	a := [V{3}, V{1}]
	println(V{1} in a)
	println(V{1} == V{1})
}
