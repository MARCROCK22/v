fn id[U](u U) U {
	return u
}

fn show[U](u U) string {
	return '${U.name} ${u}'
}

fn run[T](x T) {
	w, v := true, $d('no_such_define', 7)
	r := show(v)
	println(r)
	println(w)
}

fn main() {
	run(1)
	run('s')
}
