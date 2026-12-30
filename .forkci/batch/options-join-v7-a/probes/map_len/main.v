fn show[T](x T) {
	println('${T.name}: ${x}')
}

struct Doc {
	size int
	name string
	list []int
}

fn run[T](o ?map[string]T) {
	if o != none {
		show(o.len)
	}
}

fn main() {
	run(?map[string]int({
		'a': 1
	}))
}
