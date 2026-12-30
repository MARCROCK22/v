fn wrap[T](x T) []T {
	return [x]
}

fn same[T](x T) T {
	return x
}

fn maybe[T](x T) ?T {
	return x
}

fn show[T](x T) {
	if v := maybe(x) {
		println(wrap(v).str())
	}
	w := maybe(x) or { return }
	println(same(w).str())
	println((maybe(x) or { x }).str())
}

fn main() {
	show(1)
	show(true)
}
