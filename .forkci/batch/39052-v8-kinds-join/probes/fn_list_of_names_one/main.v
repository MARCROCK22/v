fn double(n int) string {
	return 'd${n * 2}'
}

fn id[U](u U) U {
	return u
}

fn show[U](u U) string {
	return '${U.name} ${u}'
}

fn run[T](x T) {
	v := [double]
	println(v[0](2))
	g := id(v)
	println(g[0](2))
}

fn main() {
	run(1)
	run('s')
}
