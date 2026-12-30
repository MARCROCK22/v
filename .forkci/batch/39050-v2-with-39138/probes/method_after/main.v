fn same[T](x T) T {
	return x
}

fn main() {
	a := ['a', 'b']
	println((same(a)[7] or { 'none' }).to_upper())
}
