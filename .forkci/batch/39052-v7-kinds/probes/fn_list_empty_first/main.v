fn id[U](u U) U {
	return u
}

fn show[U](u U) string {
	return '${U.name} ${u}'
}

fn run[T](x T) {
	v, w := []fn (int) string{}, true
	println(v.len)
	g := id(v)
	println(g.len)
	println(w)
}

fn main() {
	run(1)
	run('s')
}
