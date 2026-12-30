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
	list := [1]
	println(same[[]int](list)[0])
	println(listed[fn (string) string](up)[0]('x'))
}
