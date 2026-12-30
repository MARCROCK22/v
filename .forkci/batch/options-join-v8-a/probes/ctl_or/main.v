fn show[T](x T) {
	println('${T.name}: ${x}')
}

struct Doc {
	size int
	name string
	list []int
}

fn run[T](o ?[]T) {
	list := o or { return }
	show(list.len)
	if l := o {
		show(l.len + 1)
	}
}

fn main() {
	run(?[]int([1, 2]))
}
