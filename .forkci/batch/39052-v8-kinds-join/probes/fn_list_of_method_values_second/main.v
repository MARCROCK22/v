struct P {
	n int
}

fn (p P) show_it(n int) string {
	return 'P${p.n + n}'
}

fn id[U](u U) U {
	return u
}

fn show[U](u U) string {
	return '${U.name} ${u}'
}

fn run[T](x T) {
	p := P{3}
	w, v := true, [p.show_it]
	println(v[0](2))
	g := id(v)
	println(g[0](2))
	println(w)
}

fn main() {
	run(1)
	run('s')
}
