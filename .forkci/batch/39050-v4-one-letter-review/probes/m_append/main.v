fn same[T](x T) T {
	return x
}

fn main() {
	names := ['a', 'b', 'c']
	mut list := ['z']
	list << same(names)[0..2]
	println(list.join('-'))
}
