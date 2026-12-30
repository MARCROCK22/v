fn same[T](x T) T {
	return x
}

fn listed[T](x T) []T {
	return [x]
}

fn main() {
	println(listed(3)[4] or { -1 })
	println(listed('a')[4] or { 'none' })
	println(listed(3)[0] or { -1 })
}
