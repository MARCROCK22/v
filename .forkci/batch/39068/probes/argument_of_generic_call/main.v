struct Vec[T] {
	x T
	y T
}

fn vec[T](x T, y T) Vec[T] {
	return Vec[T]{x, y}
}

fn twice[T](v Vec[T]) Vec[T] {
	return Vec[T]{v.x * 2, v.y * 2}
}

fn explicit[T]() Vec[T] {
	return twice[T](vec(1.0, 2.5))
}

fn main() {
	println(vec(f32(1), 2).x)
	println(twice(vec(f32(1), 2)).x)
	println('${explicit[f32]().x} ${explicit[f32]().y}')
}
