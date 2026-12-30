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
	v := [V{1}, V{2}, V{1}]
	println(v.last_index(V{1}))
}
