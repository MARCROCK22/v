fn same[T](x T) T {
	return x
}

fn main() {
	println(same([1, 2])[7] or { -1 })
	println(same([1, 2])[0] or { -1 })
}
