fn show[T](x T) {
	println('${T.name}: ${x}')
}

fn run[T](o ?[2]T) {
	if o != none {
		show(o[1])
	}
}

fn main() {
	run(?[2]int([1, 2]!))
}
