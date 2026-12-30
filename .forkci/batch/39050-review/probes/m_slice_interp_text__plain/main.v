fn same[T](x T) T {
	return x
}

fn wrap(x int) []int {
	return [x, x]
}

fn main() {
	println('a ${wrap(1)[..1]} b')
}
