fn show[T](x T) {
	println('${T.name}: ${x}')
}

fn run(o ?[]int) {
	if o != none {
		show(o.first())
	}
}

fn main() {
	run(?[]int([1, 2]))
}
