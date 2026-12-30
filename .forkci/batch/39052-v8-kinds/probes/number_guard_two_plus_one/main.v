fn two() ?(f64, int) {
	return 2.5, 1
}

fn id[U](u U) U {
	return u
}

fn show[U](u U) string {
	return '${U.name} ${u}'
}

fn run[T](x T) {
	if a, _ := two() {
		v := a + 1
		r := show(v)
		println(r)
	}
}

fn main() {
	run(1)
	run('s')
}
