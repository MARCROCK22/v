fn same[T](x T) T {
	return x
}

fn main() {
	a := ['a', 'b']
	println(same(same(a))[0..1].join('-'))
	println(same(same(a)[0..1]).join('-'))
}
