fn show[T](x T) {
	println('${T.name}: ${x}')
}

struct Doc {
	size int
	name string
	list []int
}

fn run[T](mut o ?[]T) {
	if o != none {
		show(o.len)
	}
}

fn main() {
	mut o := ?[]int([1, 2])
	run(mut o)
}
