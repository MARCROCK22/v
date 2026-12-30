fn kind[U](x U) string {
	return '${U.name} ${x}'
}

fn run[T](x T, it u8) {
	println([x].map(kind(it)))
	println(kind(it))
}

fn main() {
	run('s', 7)
}
