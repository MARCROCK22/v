struct Vec[T] {
	x T
	y T
}

fn vec[T](x T, y T) Vec[T] {
	return Vec[T]{x, y}
}

fn same[T](x T) T {
	return x
}

fn filled[T](x T, n int) []T {
	return []T{len: n, init: x}
}

fn text(s string) string {
	return s
}

fn r[T](x T) string {
	return text(same(1.5).str())
}

fn main() {
	// Other instances of the same functions, for the default types of the literals.
	assert vec(f64(3), f64(3)).x == 3
	assert vec(4, 5).y == 5
	assert filled(7, 2) == [7, 7]
	assert filled(1.5, 1) == [1.5]
	assert same(8) == 8
	assert same(2.5) == 2.5
	println(r[string]('q') + same('z'))
}
