fn same[T](x T) T {
	return x
}

fn main() {
	a := ['a', 'b']
	b := same(a)[0..1]
	println(b.join('-'))
	c := same(a)
	println(c[0..1].join('-'))
}
