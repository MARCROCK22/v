fn id[U](u U) U {
	return u
}

fn show[U](u U) string {
	return '${U.name} ${u}'
}

fn run[T](x T) {
	w, v := true, $if T is string { [x] } $else { [x, x] }
	r := show(v)
	println(r)
	println(w)
}

fn main() {
	run(1)
	run('s')
}
