fn show[T](x T) {
	println('${T.name}: ${x}')
}

struct Doc {
	size int
	name string
	list []int
}

fn is_long[T](x T) bool {
	return x > 1
}

fn run[T](o ?[]T) {
	if o == none || is_long(o.len) {
		println('none or long')
	}
}

fn main() {
	run(?[]int([1, 2]))
	run(?[]int(none))
}
