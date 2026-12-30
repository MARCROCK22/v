fn show[T](x T) {
	println('${T.name}: ${x}')
}

fn run[T](o ?T) {
	if o != none {
		show((o))
	}
}

fn main() {
	run(?int(3))
}
