fn same[T](x T) T {
	return x
}

fn id[U](u U) U {
	return u
}

fn show[U](u U) string {
	return '${U.name} ${u}'
}

fn run[T](x T) {
	v, w := same[T], true
	println(v(x))
	g := id(v)
	println(g(x))
	println(w)
}

fn main() {
	run(1)
	run('s')
}
