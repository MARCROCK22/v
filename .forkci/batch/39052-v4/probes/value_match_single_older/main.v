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
	if true {
		a := [x]
		println(a)
	}
	y := match x.len {
		1 {
			a := x
			b := 1
			println(b)
			a
		}
		else {
			x + x
		}
	}
	z := id(y)
	println(z)
}

fn main() {
	run('s')
}
