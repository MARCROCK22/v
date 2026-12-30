struct Doc {
	size int
	name string
}

fn show[T](x T) string {
	return '${T.name}: ${x}'
}

fn same[T](x T) T {
	return x
}

fn run[T](o ?[]T) {
	if o == none {
		return
	}
	n := same(o.len)
	println(n + 1)
	for v in o {
		println(show(v))
	}
}

fn main() {
	run(?[]int([5]))
}
