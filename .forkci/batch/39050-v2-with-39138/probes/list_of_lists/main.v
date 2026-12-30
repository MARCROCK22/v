fn same[T](x T) T {
	return x
}

fn main() {
	a := [[1], [2, 3]]
	println(same(a)[1][7] or { -1 })
	println(same(a)[7] or { [9] })
	println(same(a)[1][1] or { -1 })
}
