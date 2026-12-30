fn id[U](u U) U {
	return u
}

fn show[U](u U) string {
	return '${U.name} ${u}'
}

fn run[T](x T) {
	v := unsafe {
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
