fn show[T](x T) {
	println('${T.name}: ${x}')
}

struct Doc {
	x int
	name string
}

fn run(o ?Doc) {
	if o != none {
		show(o.x)
		show(o.name)
	}
}

fn main() {
	run(?Doc(Doc{
				x: 1
				name: 'n'
			}))
}
