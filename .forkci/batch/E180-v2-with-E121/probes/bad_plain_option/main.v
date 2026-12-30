fn show[T](x T) {
	println('${T.name}: ${x}')
}

struct Doc {
	size int
	name string
	list []int
}

fn run[T](x T, o ?Doc) {
	show(o.size)
	show(x)
}

fn main() {
	run(1, ?Doc(Doc{4, 'a', []int{}}))
}
