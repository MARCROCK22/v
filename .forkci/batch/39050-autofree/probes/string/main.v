fn same[T](x T) T {
	return x
}

fn main() {
	i := 5
	println(same('abc')[i] or { `x` })
	println(same('abc')[i - 4] or { `x` })
}
