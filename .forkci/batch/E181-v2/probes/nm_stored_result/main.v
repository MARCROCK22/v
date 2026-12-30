fn kind[U](x U) string {
	return '${U.name} ${x}'
}

fn run[T](x T) {
	ys := [x].map(kind(it))
	zs := [x].map(it)
	println(kind(ys[0]))
	println(kind(zs[0]))
}

fn main() {
	run('s')
}
