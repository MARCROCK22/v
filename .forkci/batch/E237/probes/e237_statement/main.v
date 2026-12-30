fn same[T](x T) T {
	return x
}

fn listed[T](x T) []T {
	return [x]
}

fn up(s string) string {
	return s.to_upper()
}

fn show(s string) {
	println(s)
}

fn main() {
	list := [show]
	same(list)[0]('x')
}
