fn show[T](x T) {
	println('${T.name}: ${x}')
}

struct Doc {
	x int
	name string
	list []int
}

fn run[T](o ?T) {
	if o != none {
		show(o.list[0])
	}
}

fn main() {
	run(?Doc(Doc{
				list: [4]
			}))
}
