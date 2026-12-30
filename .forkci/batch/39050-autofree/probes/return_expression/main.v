fn same[T](x T) T {
	return x
}

fn find(i int) string {
	a := ['a', 'b']
	return same(a)[i] or { 'none' }
}

fn main() {
	println(find(7))
	println(find(0))
}
