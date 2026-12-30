fn same[T](x T) T {
	return x
}

fn main() {
	a := ['a', 'b']
	println(same[[]string](a)[7] or { 'none' })
}
