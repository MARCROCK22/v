fn wrap[T](x T) []T {
	return [x]
}

fn same[T](x T) T {
	return x
}

fn show[T](x T) {
	println(wrap(x).str())
	println(hidden(x).str())
}

fn main() {
	show(1)
}
