fn id[U](u U) U {
	return u
}

fn show[U](u U) string {
	return '${U.name} ${u}'
}

fn run[T](x T) {
	o := ?int(5)
	if o != none {
		v, w := o, true
		r := show(v)
		println(r)
		println(w)
	}
}

fn main() {
	run(1)
	run('s')
}
