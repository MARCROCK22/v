fn wrap[T](x T) []T {
	return [x]
}

fn same[T](x T) T {
	return x
}

fn show(x int) {
	println(wrap(missing).str())
}

fn main() {
	show(1)
}
