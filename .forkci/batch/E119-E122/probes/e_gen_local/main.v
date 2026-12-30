fn show[T](x T) {
	println('${T.name}: ${x}')
}

fn run[T](o ?[]T) {
	if o != none {
		v := o[0]
		show(v)
	}
}

fn main() {
	run(?[]int([1, 2]))
}
