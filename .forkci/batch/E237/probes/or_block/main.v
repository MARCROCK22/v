fn same[T](x T) T {
	return x
}

fn maybe[T](x T) ?T {
	return x
}

fn up(s string) string {
	return s.to_upper()
}

fn main() {
	list := [up]
	println((maybe(list) or { []fn (string) string{} })[0]('x'))
}
