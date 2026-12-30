fn maybe() ?int {
	return 5
}

fn id[U](u U) U {
	return u
}

fn show[U](u U) string {
	return '${U.name} ${u}'
}

fn run[T](x T) {
	if o := maybe() {
		v := o
		r := show(v)
		println(r)
	}
}

fn main() {
	run(1)
	run('s')
}
