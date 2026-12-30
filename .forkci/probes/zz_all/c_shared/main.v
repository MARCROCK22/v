fn show[T](value T) string {
	return 'show ${value}'
}

struct V {
	n int
}

fn (a V) == (b V) bool {
	return show(a.n) == show(b.n)
}

@[export: 'has']
fn has(n int) bool {
	return V{n} in [V{1}]
}
