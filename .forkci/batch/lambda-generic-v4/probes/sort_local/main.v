fn same[U](x U) U {
	return x
}

fn run[T](x T) {
	mut xs := [x, x + x]
	xs.sort(same(a) > same(b))
	println(xs)
}

fn main() {
	run('s')
}
