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
	println(same[int](3))
	println(same[string]('x'))
}
