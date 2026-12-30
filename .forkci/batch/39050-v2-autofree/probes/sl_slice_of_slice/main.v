fn same[T](x T) T {
	return x
}

fn main() {
	a := ['a', 'b', 'c']
	println(same(a)[1..][1..].join('-'))
}
