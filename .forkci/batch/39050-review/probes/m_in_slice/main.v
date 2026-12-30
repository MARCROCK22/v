fn same[T](x T) T {
	return x
}

fn main() {
	names := ['a', 'b', 'c']
	println('b' in same(names)[0..2])
}
