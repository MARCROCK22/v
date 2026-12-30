fn same[T](x T) T {
	return x
}

fn main() {
	a := ['a', 'b']
	println(same(a)[5..7] or { ['none'] })
	println(same(a)[0..1] or { ['none'] })
}
