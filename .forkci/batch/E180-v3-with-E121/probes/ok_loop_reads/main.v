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
	if o == none || other != none {
		return
	}
	for _ in 0 .. 2 {
		show(o.len)
	}
}

fn main() {
	run(?[]int([1, 2]), ?[]int(none))
}
