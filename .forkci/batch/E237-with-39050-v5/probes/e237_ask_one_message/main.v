fn same[T](x T) T {
	return x
}

fn listed[T](x T) []T {
	return [x]
}

fn up(s string) string {
	return s.to_upper()
}

fn all() []fn (string) string {
	return [up]
}

fn main() {
	println(all()[wrong]('x'))
}
