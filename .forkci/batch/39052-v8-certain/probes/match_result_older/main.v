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
	s := Sum('abc')
	w, v := true, match s {
		string { s }
		f64 { 'other' }
	}
	r := show(v)
	println(r)
	println(w)
}

fn main() {
	run(1)
	run('s')
}
