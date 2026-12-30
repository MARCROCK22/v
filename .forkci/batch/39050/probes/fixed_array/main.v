fn same[T](x T) T {
	return x
}

fn main() {
	i := 5
	println(same([1, 2, 3]!)[i] or { 0 })
	println(same([1, 2, 3]!)[i - 4] or { 0 })
}
