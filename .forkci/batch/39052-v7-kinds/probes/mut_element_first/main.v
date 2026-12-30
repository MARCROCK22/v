fn id[U](u U) U {
	return u
}

fn show[U](u U) string {
	return '${U.name} ${u}'
}

fn run[T](x T) {
	mut xs := [[x]]
	for mut e in xs {
		v, w := e, true
		r := show(v)
		println(r)
		println(w)
	}
}

fn main() {
	run(1)
	run('s')
}
