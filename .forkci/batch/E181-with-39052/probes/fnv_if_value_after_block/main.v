fn same[U](x U) U {
	return x
}

fn double(n int) string {
	return 'd${n * 2}'
}

fn run[T](x T) {
	xs := [x]
	if xs.len == 1 {
		v, u := x, 1
		println(same(v))
		println(u)
	}
	w, v := x, if x == x {
		fn (n int) string {
			return 'r${n}'
		}
	} else {
		double
	}
	println(v(2))
	g := same(v)
	println(g(2))
	println(same(w))
}

fn main() {
	run(1)
	run('s')
}
