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
	f := fn () int {
		v, k := ['q'], 1
		return v.len + k
	}
	println(f())
	y := id(v)
	println(y)
	println(w)
	println(x)
}

fn main() {
	run('s')
}
