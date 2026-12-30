fn id[U](u U) U {
	return u
}

fn show[U](u U) string {
	return '${U.name} ${u}'
}

fn run[T](x T) {
	xs := [x]
	v := unsafe { xs[0] }
	r := show(v)
	println(r)
}

fn main() {
	run(1)
	run('s')
}
