struct Vec[T] {
	x T
	y T
}

fn vec[T](x T, y T) Vec[T] {
	return Vec[T]{x, y}
}

struct Hold[T] {
	v Vec[T]
}

fn r[T](b bool) Hold[T] {
	return Hold[T]{
		v: if b { vec(1.0, 1.0) } else { vec(2.0, 2.0) }
	}
}

fn main() {
	// Both instances exist, called with typed arguments.
	assert vec(f32(3), f32(3)).x == 3
	assert vec(f64(3), f64(3)).x == 3
	println(r[f32](false).v.x)
}
