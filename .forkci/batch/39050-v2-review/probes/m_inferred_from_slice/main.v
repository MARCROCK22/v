fn same[T](x T) T {
	return x
}

fn main() {
	names := ['a', 'b', 'c']
	println(same(same(names)[0..2]).join('-'))
}
