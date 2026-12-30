fn show[T](value T) string {
	return 'show ${value}'
}

struct V {
	n int
}

fn (a V) + (b V) V {
	return V{show(a.n + b.n).all_after(' ').int()}
}

fn main() {
	println((V{1} + V{2}).n)
}
