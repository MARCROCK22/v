struct Vec[T] {
	x T
	y T
}

fn vec[T](x T, y T) Vec[T] {
	return Vec[T]{x, y}
}

fn twice[T](x T) Vec[[]T] {
	return Vec[[]T]{[x], [x, x]}
}

fn listed[T]() []Vec[[]T] {
	return [twice(T(1.5))]
}

fn main() {
	println(listed[f32]()[0].y)
	println(listed[f64]()[0].y)
}
