fn id[U](u U) U {
	return u
}

fn show[U](u U) string {
	return '${U.name} ${u}'
}

enum Color {
	red
	blue
}

fn run[T](x T) {
	w, v := true, Color.blue
	r := show(v)
	println(r)
	println(w)
}

fn main() {
	run(1)
	run('s')
}
