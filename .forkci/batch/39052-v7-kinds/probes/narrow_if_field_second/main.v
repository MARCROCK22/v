type Sum = f64 | string

struct Holder {
	s Sum
}

fn id[U](u U) U {
	return u
}

fn show[U](u U) string {
	return '${U.name} ${u}'
}

fn run[T](x T) {
	h := Holder{'abc'}
	if h.s is string {
		w, v := true, h.s
		r := show(v)
		println(r)
		println(w)
	}
}

fn main() {
	run(1)
	run('s')
}
