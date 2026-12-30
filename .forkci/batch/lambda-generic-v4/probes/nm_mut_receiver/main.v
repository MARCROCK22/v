fn kind[U](x U) string {
	return '${U.name} ${x}'
}

fn run[T](mut xs []T) {
	xs.sort(kind(a) > kind(b))
	println(xs)
	println(xs.map(kind(it)))
}

fn main() {
	mut ys := ['s', 't']
	run(mut ys)
}
