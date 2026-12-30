fn wrap[T](x T) []T {
	return [x]
}

fn same[T](x T) T {
	return x
}

fn show[T](x T) {
	println(wrap(1).str())
	println(same('b').str())
	println(x)
}

fn main() {
	show(1)
}
