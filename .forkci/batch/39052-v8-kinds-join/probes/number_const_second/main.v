const limit = 2.5

fn id[U](u U) U {
	return u
}

fn show[U](u U) string {
	return '${U.name} ${u}'
}

fn run[T](x T) {
	w, v := true, limit + 1
	r := show(v)
	println(r)
	println(w)
}

fn main() {
	run(1)
	run('s')
}
