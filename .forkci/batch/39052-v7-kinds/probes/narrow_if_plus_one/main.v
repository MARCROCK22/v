type Sum = f64 | string

fn id[U](u U) U {
	return u
}

fn show[U](u U) string {
	return '${U.name} ${u}'
}

fn run[T](x T) {
	s := Sum(1.5)
	if s is f64 {
		v := s + 1
		r := show(v)
		println(r)
	}
}

fn main() {
	run(1)
	run('s')
}
