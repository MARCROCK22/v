fn id[U](u U) U {
	return u
}

fn show[U](u U) string {
	return '${U.name} ${u}'
}

fn two() ?(f64, int) {
	return 2.5, 1
}

fn run[T](x T) {
	if x == x {
		a := [x]
		println(a.len)
	}
	if a, _ := two() {
		w, v := true, a + 1
		r := show(v)
		println(r)
		println(w)
	}
}

fn main() {
	run(1)
	run('s')
}
