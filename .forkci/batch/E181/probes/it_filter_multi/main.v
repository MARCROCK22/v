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
	it, w := x, 1
	println(it)
	println(w)
	ys := xs.filter(id(it) == xs[0])
	println(ys)
}

fn main() {
	run('q', ['s', 't'])
}
