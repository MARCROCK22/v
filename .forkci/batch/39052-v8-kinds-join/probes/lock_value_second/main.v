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
	w, v := true, rlock s {
		s.d
	}
	r := show(v)
	println(r)
	println(w)
}

fn main() {
	run(1)
	run('s')
}
