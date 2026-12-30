struct Doc {
	size int
}

fn show[T](x T) {
	println('${T.name}: ${x}')
}

fn same[T](x T) T {
	return x
}

fn run[T](o ?T, other ?T) {
	mut p := o
	if p == none {
		return
	}
	p = other
	show(p.size)
}

fn main() {
	run(?Doc(Doc{4}), ?Doc(none))
}
