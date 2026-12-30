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
	mut q := other
	if p != none {
		q = o
		show(p.len)
	}
	println(q == none)
}

fn main() {
	run(?[]int([1, 2]), ?[]int(none))
}
