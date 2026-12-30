fn wrap[T](x T) []T {
	return [x]
}

fn same[T](x T) T {
	return x
}

fn show[T](x T) {
	println(same(x).str())
}

fn main() {
	show(1)
	show(true)
	show(1.5)
}
