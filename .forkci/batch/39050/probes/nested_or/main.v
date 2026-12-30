fn same[T](x T) T {
	return x
}

fn main() {
	a := ['a', 'b']
	b := ['c']
	println(same(a)[7] or { same(b)[5] or { 'none' } })
}
