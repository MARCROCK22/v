fn wrap[T](x T) []T {
	return [x]
}

fn same[T](x T) T {
	return x
}

fn show[T](x T) {
	defer {
		println(wrap(x).str())
	}
	println(same(x).str())
}

fn main() {
	show(1)
}
