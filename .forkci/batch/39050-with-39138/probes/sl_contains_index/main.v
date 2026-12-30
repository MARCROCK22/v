fn same[T](x T) T {
	return x
}

fn main() {
	a := ['a', 'b']
	println(same(a)[0..1].contains('b'))
	println(same(a)[0..2].index('b'))
	println('a' in same(a)[0..1])
}
