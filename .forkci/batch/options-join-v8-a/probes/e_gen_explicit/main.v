fn show[T](x T) {
	println('${T.name}: ${x}')
}

fn run[T](o ?[]T) {
	if o != none {
		show[int](o[0])
	}
}

fn main() {
	run(?[]int([1, 2]))
}
