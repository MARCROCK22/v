fn show[T](x T) {
	println('${T.name}: ${x}')
}

fn run[T](o ?T) {
	if o != none {
		y := o
		show(y)
	}
}

fn main() {
	run(?int(3))
}
