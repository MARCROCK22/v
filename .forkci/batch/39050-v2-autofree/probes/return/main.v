fn same[T](x T) T {
	return x
}

fn find(i int) string {
	a := ['a', 'b']
	x := same(a)[i] or { return 'none' }
	return x
}

fn main() {
	println(find(7))
	println(find(0))
}
