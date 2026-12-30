fn show[T](x T) {
	println('${T.name}: ${x}')
}

struct Doc {
	size int
	name string
	list []int
}

fn run[T](o ?[]T, deep bool) {
	if o != none {
		if deep {
			for i in 0 .. 1 {
				show(o.len + i)
			}
		}
	}
}

fn main() {
	run(?[]int([1, 2]), true)
}
