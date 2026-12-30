fn id[U](u U) U {
	return u
}

fn show[U](u U) string {
	return '${U.name} ${u}'
}

fn run[T](x T) {
	f := fn (n int) string {
		return 'd${n * 2}'
	}
	w, v := true, [f]
	println(v[0](2))
	g := id(v)
	println(g[0](2))
	println(w)
}

fn main() {
	run(1)
	run('s')
}
