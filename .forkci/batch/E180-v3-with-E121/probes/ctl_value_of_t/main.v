fn show[T](x T) {
	println('${T.name}: ${x}')
}

struct Doc {
	size int
	name string
	list []int
}

fn run[T](x T) {
	show(x.size)
	show(x.list[1])
	show(x.list.len)
}

fn main() {
	run(Doc{4, 'a', [1, 2]})
}
