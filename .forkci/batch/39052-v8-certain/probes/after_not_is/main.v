fn id[U](u U) U {
	return u
}

fn show[U](u U) string {
	return '${U.name} ${u}'
}

type Sum = f64 | string

fn run[T](x T) {
	s := Sum('abc')
	if s !is string {
		return
	}
	w, v := true, s
	r := show(v)
	println(r)
	println(w)
}

fn main() {
	run(1)
	run('s')
}
