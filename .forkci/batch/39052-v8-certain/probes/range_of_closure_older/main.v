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
	f := fn (n int) i64 {
		return i64(n)
	}
	for v in 0 .. f(2) {
		r := show(v)
		println(r)
	}
}

fn main() {
	run(1)
	run('s')
}
