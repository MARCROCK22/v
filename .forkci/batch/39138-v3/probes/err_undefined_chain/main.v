fn wrap[T](x T) []T {
	return [x]
}

fn same[T](x T) T {
	return x
}

fn show[T](x T) {
	println(wrap(missing).str().len)
	println(x)
}

fn main() {
	show(1)
}
