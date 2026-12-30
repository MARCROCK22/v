fn show[T](x T) {
	println('${T.name}: ${x}')
}

fn run(o ?int) {
	if o != none {
		show(o + o)
	}
}

fn main() {
	run(?int(3))
}
