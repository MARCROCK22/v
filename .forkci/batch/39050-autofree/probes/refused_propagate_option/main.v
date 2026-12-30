fn same[T](x T) T {
	return x
}

fn find(i int) ?string {
	a := ['a', 'b']
	x := same(a)[i]?
	return x
}

fn main() {
	println(find(7) or { 'none' })
	println(find(1) or { 'none' })
}
