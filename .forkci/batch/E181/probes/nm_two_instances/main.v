fn kind[U](x U) string {
	return '${U.name} ${x}'
}

fn run[T](x T) {
	println([x].map(kind(it)))
	println([x, x].sorted(kind(a) < kind(b)).len)
}

fn main() {
	run(1)
	run('s')
	run(1.5)
}
