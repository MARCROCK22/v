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
	index, w := 5, x
	println(w)
	println(index)
	ys := []int{len: 3, init: id(index)}
	println(ys)
	println(xs.len)
}

fn main() {
	run('q', ['s', 't'])
}
