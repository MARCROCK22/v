fn id[U](u U) U {
	return u
}

fn show[U](u U) string {
	return '${U.name} ${u}'
}

fn run[T](x T) {
	if x == x {
		v := [x]
		println(v.len)
	}
	f := fn (n int) f64 {
		return f64(n) + 0.5
	}
	n := f(2) + 1
	w, v := true, n
	r := show(v)
	println(r)
	println(w)
}

fn main() {
	run(1)
	run('s')
}
