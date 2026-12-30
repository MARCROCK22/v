fn wrap[T](x T) []T {
	return [x]
}

fn same[T](x T) T {
	return x
}

fn text(n int) string {
	return n.str()
}

fn list(s string) []string {
	return [s, s]
}

fn show[T](x T) {
	println(text(x).str())
	println(list(x.str()).str())
	println(list(x.str()).join(''))
}

fn main() {
	show(1)
}
