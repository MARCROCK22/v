fn show[T](x T) {
	println('${T.name}: ${x}')
}

fn run(o ?[]int) {
	if o != none {
		v := o[0]
		show(v)
	}
}

fn main() {
	run(?[]int([1, 2]))
}
