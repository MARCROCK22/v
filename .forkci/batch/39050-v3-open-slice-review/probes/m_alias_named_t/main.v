fn same[T](x T) T {
	return x
}

type T = []string

fn list() T {
	return T(['a', 'b'])
}

fn main() {
	println(list()[7] or { 'none' })
	println(list()[0..1].join('-'))
	println(same(1))
}
