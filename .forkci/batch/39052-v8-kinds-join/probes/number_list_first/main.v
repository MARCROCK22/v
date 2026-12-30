fn id[U](u U) U {
	return u
}

fn show[U](u U) string {
	return '${U.name} ${u}'
}

fn run[T](x T) {
	n := i64(5)
	v, w := [n, 1], true
	r := show(v)
	println(r)
	println(w)
}

fn main() {
	run(1)
	run('s')
}
