fn same[T](x T) T {
	return x
}

fn listed[T](x T) []T {
	return [x]
}

fn up(s string) string {
	return s.to_upper()
}

fn main() {
	list := [up]
	println(same(same(list))[0]('x'))
}
