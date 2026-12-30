fn kind[U](x U) string {
	return '${U.name} ${x}'
}

fn run[T](x T) {
	r := [[x, x]].map(it.map(kind(it)).len + it.len)
	println(r)
}

fn main() {
	run('s')
}
