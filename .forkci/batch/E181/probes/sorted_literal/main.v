fn same[U](x U) U {
	return x
}

fn run[T](x T) {
	println([x, x + x].sorted(same(a) > same(b)))
}

fn main() {
	run('s')
}
