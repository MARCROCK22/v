fn kind[U](x U) string {
	return '${U.name} ${x}'
}

fn run[T](x T) {
	xs := []T{len: 1, init: x}
	println(xs.map(kind(it)))
}

fn main() {
	run('s')
}
