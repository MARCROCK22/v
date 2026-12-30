type T = []string

fn same[T](x T) T {
	return x
}

fn main() {
	println(same[int](1))
}
