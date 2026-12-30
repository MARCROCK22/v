fn kind[U](x U) string {
	return '${U.name} ${x}'
}

fn run[T](x T) {
	println([x, x].map([it]).filter(kind(it) != '').len)
}

fn main() {
	run('s')
}
