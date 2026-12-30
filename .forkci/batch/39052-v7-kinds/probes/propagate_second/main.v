fn some[T](x T) !T {
	return x
}

fn id[U](u U) U {
	return u
}

fn show[U](u U) string {
	return '${U.name} ${u}'
}

fn run[T](x T) {
	w, v := true, some(x)!
	r := show(v)
	println(r)
	println(w)
}

fn main() {
	run(1)
	run('s')
}
