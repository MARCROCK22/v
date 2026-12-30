fn list[V](v V) []V {
	return [v]
}

fn kind[U](x U) string {
	return '${U.name} ${x}'
}

fn run[T](x T) {
	println(list(x).map(kind(it)))
}

fn main() {
	run('s')
}
