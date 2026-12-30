fn wrap[T](x T) []T {
	return [x]
}

fn same[T](x T) T {
	return x
}

fn show[T](x T) {
	println(same(x).nothing())
}

fn main() {
	show(1)
}
