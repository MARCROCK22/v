fn wrap[T](x T) []T {
	return [x]
}

fn same[T](x T) T {
	return x
}

fn show[T](x T) {
	println(wrap(x).str())
}

fn main() {
	show(1)
	show('a')
	show(1.5)
	show(true)
	show([1])
}
