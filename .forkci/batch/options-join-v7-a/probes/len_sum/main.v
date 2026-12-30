fn show[T](x T) {
	println('${T.name}: ${x}')
}

struct Doc {
	size int
	name string
	list []int
}

fn run[T](o ?[]T) {
	if o != none {
		show(o.len + 1)
		show(-o.len)
		show(o.len > 1)
	}
}

fn main() {
	run(?[]int([1, 2]))
}
