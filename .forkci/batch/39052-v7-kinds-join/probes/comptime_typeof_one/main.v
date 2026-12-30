fn id[U](u U) U {
	return u
}

fn show[U](u U) string {
	return '${U.name} ${u}'
}

fn run[T](x T) {
	v := typeof(x).name
	r := show(v)
	println(r)
}

fn main() {
	run(1)
	run('s')
}
