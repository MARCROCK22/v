struct Holder {
	d f64
}

fn id[U](u U) U {
	return u
}

fn show[U](u U) string {
	return '${U.name} ${u}'
}

fn run[T](x T) {
	h := Holder{2.5}
	w, v := true, h.d + 1
	r := show(v)
	println(r)
	println(w)
}

fn main() {
	run(1)
	run('s')
}
