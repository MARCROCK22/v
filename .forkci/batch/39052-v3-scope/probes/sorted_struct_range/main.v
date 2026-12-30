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
	for a in 6 .. 7 {
		println(a)
		ps := [P{2}, P{1}].sorted(a < b)
		println(ps[0].n)
		println(x)
	}
}

fn main() {
	run('s')
}
