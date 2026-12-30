struct P {
	n int
}

fn (a P) < (b P) bool {
	return a.n < b.n
}

fn id[U](x U) U {
	return x
}

fn some[U](v U, ok bool) ?U {
	return if ok { v } else { none }
}

fn run[T](x T) {
	for v in 6 .. 7 {
		println(v)
		f := fn (v []string) []string {
			return id(v)
		}
		println(f(['q']))
		println(x)
	}
}

fn main() {
	run('s')
}
