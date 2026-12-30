fn show[T](x T) {
	println('${T.name}: ${x}')
}

struct Doc {
	size int
	name string
	list []int
}

fn run[T](o ?T) {
	if o == none {
		return
	}
	show(o.size)
	show(o.name)
}

fn main() {
	run(?Doc(Doc{4, 'a', []int{}}))
}
