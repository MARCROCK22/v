fn wrap[T](x T) []T {
	return [x]
}

fn show[T](x T) {
	println([1, 2].map(wrap(x).str()).join('-'))
	println([1, 2].map(wrap(x).len))
}

fn main() {
	show(7)
}
