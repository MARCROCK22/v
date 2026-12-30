fn wrap[T](x T) []T {
	return [x]
}

fn same[T](x T) T {
	return x
}

fn show[T](x T) {
	n := wrap(x).str() + 1
	println(n)
}

fn main() {
	show(1)
}
