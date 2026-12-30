struct Doc {
	size int
}

fn show[T](x T) {
	println('${T.name}: ${x}')
}

fn same[T](x T) T {
	return x
}

fn run[T](x T, o ?Doc, other ?Doc) {
	mut p := o
	if p != none {
		p = other
		show(p.size)
	}
	println(x)
}

fn main() {
	run('a', ?Doc(Doc{4}), ?Doc(none))
}
