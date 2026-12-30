struct Doc {
	size int
}

fn show[T](x T) {
	println('${T.name}: ${x}')
}

fn same[T](x T) T {
	return x
}

fn run[T](o ?[]T, other ?[]T) {
	mut p := o
	for p != none {
		show(p.len)
		p = other
		break
	}
}

fn main() {
	run(?[]int([1, 2]), ?[]int(none))
}
