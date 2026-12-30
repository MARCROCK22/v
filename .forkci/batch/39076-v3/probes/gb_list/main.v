fn show[T](x T) {
	println('${T.name}: ${x}')
}

fn kind[T](x T) string {
	_ = x
	return T.name
}

fn first[T](a []T) string {
	_ = a
	return T.name
}

fn run[T](o ?[]T) {
	if o != none {
		println(first(o))
		println(kind(o))
		for v in o {
			show(v)
		}
	}
}

fn main() {
	run(?[]int([1, 2]))
}
