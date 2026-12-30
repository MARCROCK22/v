fn one[V](v V) ?V {
	return v
}

fn kind[U](x U) string {
	return '${U.name} ${x}'
}

fn run[T](x T) {
	if v := one(x) {
		println(kind(v))
	}
}

fn main() {
	run('s')
}
