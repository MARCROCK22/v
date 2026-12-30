fn kind[U](x U) string {
	return '${U.name} ${x}'
}

fn run[T](x T) {
	a, b := 1.5, u8(2)
	println([x, x].sorted(kind(a) < kind(b)).len)
	println(kind(a))
	println(kind(b))
}

fn main() {
	run('s')
}
