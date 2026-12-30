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
	v, w := __offsetof(P, n) + 1, true
	r := show(v)
	println(r)
	println(w)
}

fn main() {
	run(1)
	run('s')
}
