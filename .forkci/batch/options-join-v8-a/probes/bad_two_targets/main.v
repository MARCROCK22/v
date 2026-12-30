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
	mut n := 0
	if p != none {
		p, n = other, 1
		show(p.len)
	}
	println(n)
}

fn main() {
	run(?[]int([1, 2]), ?[]int(none))
}
