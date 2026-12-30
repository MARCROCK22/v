fn show[T](x T) {
	println('${T.name}: ${x}')
}

struct Doc {
	size int
	name string
	list []int
}

fn run[T](x T, o ?Doc) {
	if o != none {
		show(o.size)
	}
	if o == none {
		return
	}
	show(o.name)
	show(x)
}

fn main() {
	run(true, ?Doc(Doc{4, 'a', []int{}}))
}
