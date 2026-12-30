fn same[T](x T) T {
	return x
}

fn main() {
	a := ['a', 'b']
	mut x := ''
	x = same(a)[7] or { 'none' }
	println(x)
}
