fn show[T](x T) {
	println('${T.name}: ${x}')
}

struct Doc {
	size int
	name string
	list []int
}

fn run[T](o ?T) {
	if o != none {
		show(o.list.len)
	}
}

fn main() {
	run(?Doc(Doc{4, 'a', [1, 2]}))
}
