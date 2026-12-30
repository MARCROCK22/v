fn show[T](x T) {
	println('${T.name}: ${x}')
}

struct Doc {
	size int
	name string
	list []int
}

fn run[T](o ?[]T, other ?[]T) {
	mut p := o
	if p != none {
		p = other
		show(p.len)
	}
}

fn main() {
	run(?[]int([1]), ?[]int(none))
}
