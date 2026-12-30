fn same[T](x T) T {
	return x
}

fn main() {
	a := [['a', 'b'], ['c']]
	println(same(a)[0].join('-'))
	println(same(a)[0][0..1].join('-'))
	println(same(a)[0..1][0].join('-'))
}
