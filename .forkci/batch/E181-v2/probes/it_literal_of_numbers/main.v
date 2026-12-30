fn kind[U](x U) string {
	return '${U.name} ${x}'
}

fn run[T](x T) {
	println([1, 2].map(kind(it)))
	println(x)
}

fn main() {
	run('s')
}
