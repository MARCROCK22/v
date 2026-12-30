fn show[T](x T) {
	println('${T.name}: ${x}')
}

struct Doc {
	size int
	name string
	list []int
}

fn run[T](x T, d Doc) {
	show(d.nope)
	show(x)
}

fn main() {
	run(1, Doc{})
}
