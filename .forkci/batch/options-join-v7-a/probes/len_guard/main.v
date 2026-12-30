fn show[T](x T) {
	println('${T.name}: ${x}')
}

struct Doc {
	size int
	name string
	list []int
}

fn run[T](o ?[]T) {
	if o == none {
		return
	}
	show(o.len)
}

fn main() {
	run(?[]int([1, 2]))
}
