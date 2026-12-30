fn id[U](u U) U {
	return u
}

fn show[U](u U) string {
	return '${U.name} ${u}'
}

fn run[T](x T) {
	v, w := f32(1.5) * 2.0, true
	r := show(v)
	println(r)
	println(w)
}

fn main() {
	run(1)
	run('s')
}
