fn id[U](u U) U {
	return u
}

fn show[U](u U) string {
	return '${U.name} ${u}'
}

fn run[T](x T) {
	v := []fn (int) string{}
	println(v.len)
	g := id(v)
	println(g.len)
}

fn main() {
	run(1)
	run('s')
}
