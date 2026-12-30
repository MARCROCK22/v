struct Once {
mut:
	done bool
}

fn (mut o Once) next() ?f64 {
	if o.done {
		return none
	}
	o.done = true
	return 2.5
}

fn id[U](u U) U {
	return u
}

fn show[U](u U) string {
	return '${U.name} ${u}'
}

fn run[T](x T) {
	for a in Once{} {
		v := a + 1
		r := show(v)
		println(r)
	}
}

fn main() {
	run(1)
	run('s')
}
