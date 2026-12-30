fn same[T](x T) T {
	return x
}

fn give[T](x T) !T {
	return x
}

fn main() {
	names := ['a', 'b', 'c']
	println((give(names) or { names })[7] or { 'none' })
}
