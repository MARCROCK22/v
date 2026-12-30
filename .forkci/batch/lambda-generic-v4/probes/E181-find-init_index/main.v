fn kind[U](x U) string {
	return '${U.name} ${x}'
}

fn run[T](x T) {
	println([]string{len: 2, init: kind(index)})
	println(x)
}

fn main() {
	run('s')
}
