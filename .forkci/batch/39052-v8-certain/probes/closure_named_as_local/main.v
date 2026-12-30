fn id[U](u U) U {
	return u
}

fn show[U](u U) string {
	return '${U.name} ${u}'
}

fn run[T](x T) {
	if x == x {
		f := [x]
		println(f.len)
	}
	k, f := true, fn (n int) f64 {
		return f64(n) + 0.5
	}
	w, v := k, f(2) + 1
	r := show(v)
	println(r)
	println(w)
}

fn main() {
	run(1)
	run('s')
}
