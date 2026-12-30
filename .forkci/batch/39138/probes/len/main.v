fn wrap[T](x T) []T {
	return [x]
}

fn same[T](x T) T {
	return x
}

fn show[T](x T) {
	println(wrap(x).len)
	println(wrap(x).str().len)
}

fn main() {
	show(1)
	show('a')
}
