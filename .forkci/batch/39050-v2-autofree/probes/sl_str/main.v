fn same[T](x T) T {
	return x
}

fn main() {
	a := ['a', 'b']
	println(same(a)[0..1].str())
	println(same(a)[0..1])
	println('${same(a)[0..1]}')
}
