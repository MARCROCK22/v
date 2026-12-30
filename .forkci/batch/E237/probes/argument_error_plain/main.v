fn same[T](x T) T {
	return x
}

fn maybe[T](x T) ?T {
	return x
}

fn up(s string) string {
	return s.to_upper()
}

fn all(n int) []fn (string) string {
	return [up]
}

fn main() {
	println(all(wrong)[0]('x'))
}
