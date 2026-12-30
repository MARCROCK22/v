fn same[T](x T) T {
	println('call')
	return x
}

fn main() {
	a := ['a', 'b']
	println(same(a)[0..1].join('-'))
}
