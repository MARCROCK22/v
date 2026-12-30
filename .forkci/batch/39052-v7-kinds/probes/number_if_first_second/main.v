fn id[U](u U) U {
	return u
}

fn show[U](u U) string {
	return '${U.name} ${u}'
}

fn run[T](x T) {
	n := i64(5)
	w, v := true, if x == x { 0 } else { n }
	r := show(v)
	println(r)
	println(w)
}

fn main() {
	run(1)
	run('s')
}
