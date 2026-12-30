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
	v := r'a\n'
	w := 1
	y := id(v)
	println(y)
	println(w)
	println(x)
	println(xs.len)
}

fn main() {
	run('q', ['s', 't'])
}
