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
	a := 7
	b := true
	println(a)
	println(b)
	ys := [x, x + x].sorted(id(a) > id(b))
	println(ys)
}

fn main() {
	run('s')
}
