enum Color {
	red
	green
}

fn id[U](u U) U {
	return u
}

fn show[U](u U) string {
	return '${U.name} ${u}'
}

fn run[T](x T) {
	v, w := [Color.green], true
	r := show(v)
	println(r)
	println(w)
}

fn main() {
	run(1)
	run('s')
}
