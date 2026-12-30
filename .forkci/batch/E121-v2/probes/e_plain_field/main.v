fn show[T](x T) {
	println('${T.name}: ${x}')
}

struct Doc {
	x int
	name string
	list []int
}

fn run(o ?Doc) {
	if o != none {
		show(o.x)
	}
}

fn main() {
	run(?Doc(Doc{
				x: 1
			}))
}
