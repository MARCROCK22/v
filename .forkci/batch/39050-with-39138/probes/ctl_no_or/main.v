fn same[T](x T) T {
	return x
}

fn main() {
	a := ['a', 'b']
	println(same(a)[1])
	println(same(a)[1].to_upper())
	println(same(a)[1].len)
}
