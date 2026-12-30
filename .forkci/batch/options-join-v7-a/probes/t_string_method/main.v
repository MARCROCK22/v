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
		show(o.to_upper())
	}
}

fn main() {
	run(?string('abc'))
}
