fn show[T](value T) string {
	return 'show ${value}'
}

struct V {
	n int
}

fn (a V) < (b V) bool {
	return show(a.n) < show(b.n)
}

struct O {
	v V
}

fn main() {
	mut v := [O{V{2}}, O{V{1}}]
	v.sort(a.v < b.v)
	println(v.map(it.v.n))
}
