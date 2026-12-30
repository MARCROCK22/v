fn same[T](x T) T {
	return x
}

fn main() {
	a := ['a', 'b']
	i := 5
	println(same(a)[i] or { 'none' })
	println(same(a)[i - 4] or { 'none' })
}
