fn wrap[T](x T) []T {
	return [x]
}

fn same[T](x T) T {
	return x
}

fn show[T](x T) {
	println([1, 2].map(wrap(x).len + it))
	println([1, 2].map(wrap(x).str()))
}

fn main() {
	show(1)
}
