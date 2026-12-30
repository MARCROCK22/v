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
	println(x)
	ys := xs.sorted(|a, b| id(a) > id(b))
	println(ys)
}

fn main() {
	run('q', ['s', 't'])
}
