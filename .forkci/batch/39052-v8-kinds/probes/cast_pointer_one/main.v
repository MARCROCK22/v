fn double(n int) string {
	return 'd${n * 2}'
}

fn id[U](u U) U {
	return u
}

fn show[U](u U) string {
	return '${U.name} ${u}'
}

fn run[T](x T) {
	v := u64(voidptr(double)) > 0
	r := show(v)
	println(r)
}

fn main() {
	run(1)
	run('s')
}
