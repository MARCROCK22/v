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

fn try[T](x T, y T) !Vec[T] {
	if x > y {
		return error('no')
	}
	return Vec[T]{x, y}
}

fn r[T]() !Vec[T] {
	return try(1.0, 1.0)!
}

fn main() {
	// Other instances of the same functions, for the default types of the literals.
	assert vec(f64(3), f64(3)).x == 3
	assert vec(4, 5).y == 5
	assert filled(7, 2) == [7, 7]
	assert filled(1.5, 1) == [1.5]
	assert same(8) == 8
	assert same(2.5) == 2.5
	println((r[f32]() or { panic(err) }).x)
}
