fn show[T](x T) {
	println('${T.name}: ${x}')
}

fn run(o ?[2]int) {
	if o != none {
		show(o[1])
	}
}

fn main() {
	run(?[2]int([1, 2]!))
}
