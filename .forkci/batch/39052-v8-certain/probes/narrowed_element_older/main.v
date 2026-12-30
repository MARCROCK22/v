fn id[U](u U) U {
	return u
}

fn show[U](u U) string {
	return '${U.name} ${u}'
}

type Sum = f64 | string

fn run[T](x T) {
	if x == x {
		v := [x]
		println(v.len)
	}
	xs := [Sum('abc')]
	if xs[0] is string {
		w, v := true, xs[0]
		r := show(v)
		println(r)
		println(w)
	}
}

fn main() {
	run(1)
	run('s')
}
