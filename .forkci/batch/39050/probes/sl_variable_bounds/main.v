fn same[T](x T) T {
	return x
}

fn main() {
	a := ['a', 'b']
	i := 1
	println(same(a)[i..i + 1].join('-'))
}
