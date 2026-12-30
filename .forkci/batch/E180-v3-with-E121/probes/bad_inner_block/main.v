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
	if p != none {
		if other == none {
			p = other
		}
		show(p.len)
	}
}

fn main() {
	run(?[]int([1, 2]), ?[]int(none))
}
