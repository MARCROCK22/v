fn show[T](value T) string {
	return 'show ${value}'
}

struct V {
	n int
}

fn (a V) == (b V) bool {
	return show(a.n) == show(b.n)
}

fn (a V) < (b V) bool {
	return show(a.n) < show(b.n)
}

fn main() {
	mut versions := [V{3}, V{1}]
	println(V{1} in versions)
	versions.sort()
	println(versions.map(it.n))
}
