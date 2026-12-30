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
	mut v := [[V{2}, V{1}], [V{4}, V{3}]]
	for mut x in v {
		x.sort()
	}
	println(v.map(it.map(it.n)))
}
