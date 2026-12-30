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
	v := rlock s {
		s.d
	}
	r := show(v)
	println(r)
}

fn main() {
	run(1)
	run('s')
}
