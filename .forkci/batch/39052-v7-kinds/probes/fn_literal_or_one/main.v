fn maybe_fn() ?fn (int) string {
	return none
}

fn id[U](u U) U {
	return u
}

fn show[U](u U) string {
	return '${U.name} ${u}'
}

fn run[T](x T) {
	v := maybe_fn() or {
		fn (n int) string {
			return 'd${n * 2}'
		}
	}
	println(v(2))
	g := id(v)
	println(g(2))
}

fn main() {
	run(1)
	run('s')
}
