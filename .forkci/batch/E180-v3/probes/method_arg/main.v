fn show[T](x T) {
	println('${T.name}: ${x}')
}

struct Doc {
	size int
	name string
	list []int
}

fn run[T](o ?[]T, x T) {
	if o != none {
		show(o.index(x))
		show(o.contains(x))
	}
}

fn main() {
	run(?[]int([1, 2]), 2)
}
