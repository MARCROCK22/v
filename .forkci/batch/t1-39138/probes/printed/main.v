fn wrap[T](x T) []T {
	return [x]
}

fn same[T](x T) T {
	return x
}

fn show[T](x T) {
	println(wrap(x))
	println(same(x))
	println('${wrap(x)}')
}

fn main() {
	show(1)
	show(true)
}
