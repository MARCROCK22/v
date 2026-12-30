fn id[U](u U) U {
	return u
}

fn show[U](u U) string {
	return '${U.name} ${u}'
}

fn run[T](x T) {
	m := {
		'k': x
	}
	v, w := m.keys(), true
	r := show(v)
	println(r)
	println(w)
}

fn main() {
	run(1)
	run('s')
}
