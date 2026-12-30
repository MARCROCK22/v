fn same[T](x T) T {
	return x
}

fn main() {
	a := ['a', 'b']
	println((same(a)[5..7] or { ['x', 'y'] }).join('-'))
}
