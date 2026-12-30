fn wrap[T](x T) []T {
	return [x]
}

fn same[T](x T) T {
	return x
}

fn show[A, B](x A, y B) {
	println(wrap(x).str() + wrap(y).str())
	println(same(y).str())
}

fn main() {
	show(1, true)
	show(false, 2)
}
