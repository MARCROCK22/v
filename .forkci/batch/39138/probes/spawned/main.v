fn wrap[T](x T) []T {
	return [x]
}

fn same[T](x T) T {
	return x
}

fn text[T](x T) string {
	return wrap(x).str()
}

fn show[T](x T) {
	t := spawn text(x)
	println(t.wait())
}

fn main() {
	show(1)
}
