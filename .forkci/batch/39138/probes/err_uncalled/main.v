fn wrap[T](x T) []T {
	return [x]
}

fn same[T](x T) T {
	return x
}

fn show[T](x T) {
	println(wrap(missing).str())
	println(x)
}

fn main() {
	println(1)
}
