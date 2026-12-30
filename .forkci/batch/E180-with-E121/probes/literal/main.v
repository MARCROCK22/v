fn show[T](x T) {
	println('${T.name}: ${x}')
}

struct Doc {
	size int
	name string
	list []int
}

fn run[T](x T) {
	f := fn (o ?[]int) {
		if o != none {
			show(o.len)
		}
	}
	f([1, 2])
	show(x)
}

fn main() {
	run(true)
}
