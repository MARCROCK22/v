fn wrap[T](x T) []T {
	return [x]
}

fn show[T](x T, items []T) {
	println(wrap(items.map(wrap(x).len + 1)).str())
	println(wrap(items.map(wrap(it).str())).len.str())
}

fn main() {
	show(1, [1, 2])
}
