fn wrap[T](x T) []T {
	return [x]
}

fn same[T](x T) T {
	return x
}

fn print_text(s string) {
	println(s)
}

fn show[T](x T) {
	print_text(wrap(x).str())
	print_text(same(x).str() + same(x).str())
}

fn main() {
	show(1)
	show(true)
}
