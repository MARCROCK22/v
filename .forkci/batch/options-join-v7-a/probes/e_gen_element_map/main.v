fn show[T](x T) {
	println('${T.name}: ${x}')
}

fn run[T](o ?map[string]T) {
	if o != none {
		show(o['a'])
	}
}

fn main() {
	run(?map[string]int({
				'a': 1
			}))
}
