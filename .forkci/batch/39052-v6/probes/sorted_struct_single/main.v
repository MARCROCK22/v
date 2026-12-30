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
	ps := [P{2}, P{1}].sorted(a < b)
	println(ps[0].n)
	println(x)
}

fn main() {
	run('s')
}
