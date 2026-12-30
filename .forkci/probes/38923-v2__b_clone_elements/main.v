fn show[T](value T) string {
	return 'show ${value}'
}

struct V {
	n int
}

fn (v V) clone() V {
	return V{show(v.n).all_after(' ').int()}
}

fn main() {
	x := [V{1}]
	y := x.clone()
	println(y[0].n)
}
