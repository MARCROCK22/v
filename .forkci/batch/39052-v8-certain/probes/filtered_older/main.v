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
	xs := [x, x]
	w, v := true, xs.filter(it == x)
	r := show(v)
	println(r)
	println(w)
}

fn main() {
	run(1)
	run('s')
}
