fn same[T](x T) T {
	return x
}

fn main() {
	a := ['a', 'b']
	b := same(a)
	x := b[7] or { 'none' }
	println(x)
}
