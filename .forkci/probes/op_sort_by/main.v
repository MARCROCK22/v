fn show[T](value T) string {
	return 'show ${value}'
}

struct V {
	n int
}

fn (a V) < (b V) bool {
	return show(a.n) < show(b.n)
}

fn main() {
	mut a := [V{3}, V{1}]
	a.sort(a < b)
	println(a.map(it.n))
}
