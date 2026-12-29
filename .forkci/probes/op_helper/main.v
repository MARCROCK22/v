fn show[T](value T) string {
	return 'show ${value}'
}

struct V {
	n int
}

fn same(a V, b V) bool {
	return show(a.n) == show(b.n)
}

fn (a V) == (b V) bool {
	return same(a, b)
}

fn main() {
	println(V{1} in [V{1}])
}
