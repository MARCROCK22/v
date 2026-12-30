fn same[U](x U) U {
	return x
}

fn run[T](xs []T) {
	println(xs.sorted(same(a) > same(b)))
}

fn main() {
	run(['s', 'ss'])
}
