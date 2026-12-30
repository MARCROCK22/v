fn id[U](x U) U {
	return x
}

fn each[U](xs []U, f fn (U) U) []U {
	mut out := []U{}
	for x in xs {
		out << f(x)
	}
	return out
}

fn run[T](x T, xs []T) {
	v, w := x, 1
	println(v)
	println(w)
	f := fn [T](v T) T {
		return id(v)
	}
	ys := f(xs[1])
	println(ys)
}

fn main() {
	run('q', ['s', 't'])
}
