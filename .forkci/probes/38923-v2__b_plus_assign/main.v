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
	mut v := V{1}
	v += V{2}
	println(v.n)
}
