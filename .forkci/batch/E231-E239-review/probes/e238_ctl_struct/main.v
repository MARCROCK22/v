struct T {
	n int
}

fn same[T](x T) T {
	return x
}

fn main() {
	println(same(1))
}
