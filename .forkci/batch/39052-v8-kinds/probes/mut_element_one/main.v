fn id[U](u U) U {
	return u
}

fn show[U](u U) string {
	return '${U.name} ${u}'
}

fn run[T](x T) {
	mut xs := [[x]]
	for mut e in xs {
		v := e
		r := show(v)
		println(r)
	}
}

fn main() {
	run(1)
	run('s')
}
