fn same[T](x T) T {
	return x
}

fn up(s string) string {
	return s.to_upper()
}

fn maybe[T](x T) ?T {
	return x
}

fn main() {
	list := [up]
	println(maybe(list)?[0]('x'))
}
