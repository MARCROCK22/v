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
	v := if x == x {
		fn (n int) string {
			return 'd${n * 2}'
		}
	} else {
		double
	}
	println(v(2))
	g := id(v)
	println(g(2))
}

fn main() {
	run(1)
	run('s')
}
