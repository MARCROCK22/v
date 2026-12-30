fn show[T](x T) {
	println('${T.name}: ${x}')
}

struct Doc {
	size int
	name string
	list []int
}

fn same[T](x T) T {
	return x
}

fn run[T](o ?[]T) {
	if o != none {
		show(same(o.len))
	}
}

fn main() {
	run(?[]int([1, 2]))
}
