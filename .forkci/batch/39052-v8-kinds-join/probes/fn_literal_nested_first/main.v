fn id[U](u U) U {
	return u
}

fn show[U](u U) string {
	return '${U.name} ${u}'
}

fn run[T](x T) {
	v, w := fn (n int) fn () string {
		return fn [n] () string {
			return 'n${n}'
		}
	}, true
	println(v(2)())
	g := id(v)
	println(g(2)())
	println(w)
}

fn main() {
	run(1)
	run('s')
}
