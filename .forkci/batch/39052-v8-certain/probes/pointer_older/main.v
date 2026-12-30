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
	y := x
	w, v := true, *(&y)
	r := show(v)
	println(r)
	println(w)
}

fn main() {
	run(1)
	run('s')
}
