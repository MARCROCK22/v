fn wrap[T](x T) []T {
	return [x]
}

fn same[T](x T) T {
	return x
}

enum Color {
	red
	blue
}

fn show[T](x T) {
	println(wrap(x).str())
	println(same(x).str())
}

fn main() {
	show(Color.red)
}
