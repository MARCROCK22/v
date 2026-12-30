fn wrap[T](x T) []T {
	return [x, x]
}

fn need(s string) string {
	return s
}

fn show[T](x T) string {
	return need(wrap(x)[0].str())
}

fn main() {
	println(show(1))
	println(show('a'))
}
