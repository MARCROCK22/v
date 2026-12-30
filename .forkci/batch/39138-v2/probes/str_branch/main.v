fn wrap[T](x T) []T {
	return [x]
}

fn same[T](x T) T {
	return x
}

fn show[T](x T) {
	s := if wrap(x).len > 0 { wrap(x).str() } else { same(x).str() }
	println(s)
}

fn main() {
	show(1)
	show(true)
}
