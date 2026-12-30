struct Holder {
	d f64
}

fn id[U](u U) U {
	return u
}

fn show[U](u U) string {
	return '${U.name} ${u}'
}

fn run[T](x T) {
	shared s := Holder{2.5}
	v, w := rlock s {
		s.d
	}, true
	r := show(v)
	println(r)
	println(w)
}

fn main() {
	run(1)
	run('s')
}
