fn wrap[T](x T) []T {
	return [x]
}

fn same[T](x T) T {
	return x
}

fn show[T](x T) {
	println(wrap[T](x).str())
	println(same[T](x).str())
}

fn main() {
	show[int](1)
	show(true)
}
