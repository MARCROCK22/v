fn id[U](u U) U {
	return u
}

fn show[U](u U) string {
	return '${U.name} ${u}'
}

fn run[T](x T) {
	v := fn (n int) fn () string {
		return fn [n] () string {
			return 'n${n}'
		}
	}
	println(v(2)())
	g := id(v)
	println(g(2)())
}

fn main() {
	run(1)
	run('s')
}
