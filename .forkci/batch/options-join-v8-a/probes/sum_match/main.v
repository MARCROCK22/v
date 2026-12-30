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
	match v {
		string { show(v.len) }
		[]int { show(v.len + 10) }
	}
	show(x)
}

fn main() {
	run(true, Value('abc'))
	run(1, Value([1]))
}
