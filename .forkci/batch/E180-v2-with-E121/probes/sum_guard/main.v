fn show[T](x T) {
	println('${T.name}: ${x}')
}

struct Doc {
	size int
	name string
	list []int
}

type Value = []int | string

fn run[T](x T, v Value) {
	if v !is string {
		return
	}
	show(v.len)
	show(x)
}

fn main() {
	run(true, Value('abc'))
}
