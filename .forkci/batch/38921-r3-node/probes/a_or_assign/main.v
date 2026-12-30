struct Vec[T] {
	x T
	y T
}

fn vec[T](x T, y T) Vec[T] {
	return Vec[T]{x, y}
}

fn maybe[T](x T, y T, ok bool) ?Vec[T] {
	if !ok {
		return none
	}
	return Vec[T]{x, y}
}

fn r[T](ok bool) T {
	mut v := Vec[T]{}
	v = maybe(1.0, 1.0, ok) or { vec(2.0, 2.0) }
	return v.x
}

fn both() {
	assert (maybe(f32(3), f32(3), true) or { panic('none') }).x == 3
	assert (maybe(f64(3), f64(3), true) or { panic('none') }).x == 3
}

fn main() {
	both()
	// Both instances exist, called with typed arguments.
	assert vec(f32(3), f32(3)).x == 3
	assert vec(f64(3), f64(3)).x == 3
	println(r[f32](false))
}
