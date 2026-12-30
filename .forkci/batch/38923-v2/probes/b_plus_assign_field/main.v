fn show[T](value T) string {
	return 'show ${value}'
}

struct V {
	n int
}

fn (a V) + (b V) V {
	return V{show(a.n + b.n).all_after(' ').int()}
}

struct O {
mut:
	v V
}

fn main() {
	mut o := O{V{1}}
	o.v += V{2}
	println(o.v.n)
}
