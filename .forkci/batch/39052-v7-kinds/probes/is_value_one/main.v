type Sum = f64 | string

fn id[U](u U) U {
	return u
}

fn show[U](u U) string {
	return '${U.name} ${u}'
}

fn run[T](x T) {
	s := Sum('abc')
	v := s is string
	r := show(v)
	println(r)
}

fn main() {
	run(1)
	run('s')
}
