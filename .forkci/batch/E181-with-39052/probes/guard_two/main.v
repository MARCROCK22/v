fn two[V](v V) ?(V, int) {
	return v, 1
}

fn kind[U](x U) string {
	return '${U.name} ${x}'
}

fn run[T](x T) {
	if v, w := two(x) {
		println(kind(v))
		println(w)
	}
}

fn main() {
	run('s')
}
