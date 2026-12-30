fn wrap[T](x T) []T {
	return [x]
}

fn same[T](x T) T {
	return x
}

fn inner[T](y T) {
	println(wrap(y).str())
	println(same(y).str())
}

fn show[T](x T) {
	inner(x)
	inner(wrap(x))
}

fn main() {
	show(1)
}
