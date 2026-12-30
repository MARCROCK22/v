type Sum = f64 | string

fn id[U](u U) U {
	return u
}

fn show[U](u U) string {
	return '${U.name} ${u}'
}

fn run[T](x T) {
	s := Sum('abc')
	match s {
		string {
		v, w := s, true
		r := show(v)
		println(r)
		println(w)
		}
		else {}
	}
}

fn main() {
	run(1)
	run('s')
}
