fn show[T](x T) {
	println('${T.name}: ${x}')
}

fn run(o ?[]int) {
	if o != none {
		for v in o {
			show(v)
		}
	}
}

fn main() {
	run(?[]int([1, 2]))
}
