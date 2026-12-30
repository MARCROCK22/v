fn same[T](x T) T {
	return x
}

fn main() {
	a := ['a', 'b']
	println(same(a)[0..2].map(it + 'x').join('-'))
	println(same(a)[0..2].filter(it == 'a').join('-'))
}
