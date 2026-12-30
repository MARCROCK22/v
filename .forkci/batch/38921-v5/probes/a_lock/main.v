struct Vec[T] {
	x T
	y T
}

fn vec[T](x T, y T) Vec[T] {
	return Vec[T]{x, y}
}

fn r[T]() Vec[T] {
	shared s := Vec[T]{}
	return lock s {
		vec(1.0, 1.0)
	}
}

fn main() {
	// Both instances exist, called with typed arguments.
	assert vec(f32(3), f32(3)).x == 3
	assert vec(f64(3), f64(3)).x == 3
	println(r[f32]().x)
}
