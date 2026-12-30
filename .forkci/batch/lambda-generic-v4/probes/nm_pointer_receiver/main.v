fn kind[U](x U) string {
	return '${U.name} ${x}'
}

fn run[T](xs &[]T) {
	println(xs.map(kind(it)))
}

fn main() {
	run(&['s'])
}
