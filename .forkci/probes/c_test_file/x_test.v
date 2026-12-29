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

fn test_it() {
	assert V{1} in [V{1}]
	mut v := [V{2}, V{1}]
	v.sort()
	assert v[0].n == 1
}
