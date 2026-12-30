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
	v := 7
	w := true
	println(v)
	println(w)
	ys := [[x]].map(|v| id(v))
	println(ys)
}

fn main() {
	run('s')
}
