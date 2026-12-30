struct Vec[T] {
	x T
	y T
}

fn vec[T](x T, y T) Vec[T] {
	return Vec[T]{x, y}
}

fn all(f fn () []Vec[f64]) []Vec[f64] {
	return f()
}

fn listed[T]() []Vec[T] {
	b := all(fn () []Vec[f64] {
		return [vec(1.0, 2.5)]
	})
	println(b[0].y)
	return [vec(3.0, 4.5)]
}

fn main() {
	println(listed[f32]()[0].y)
	println(listed[f64]()[0].y)
}
