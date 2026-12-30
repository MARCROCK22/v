fn show[T](x T) {
	println('${T.name}: ${x}')
}

fn run[T](o ?[]T) {
	if o != none {
		for v in o {
			show(v)
		}
	}
}

fn main() {
	run(?[]int([1, 2]))
}
