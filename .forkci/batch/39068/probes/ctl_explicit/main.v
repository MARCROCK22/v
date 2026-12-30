struct Vec[T] {
	x T
	y T
}

fn vec[T](x T, y T) Vec[T] {
	return Vec[T]{x, y}
}

fn listed[T]() []Vec[T] {
	return [vec[T](1.0, 2.5)]
}

fn casted[T]() []Vec[T] {
	return [vec(T(1.0), T(2.5))]
}

fn wide[T](x T) []Vec[f64] {
	return [vec(1.0, 2.5), vec(f64(x), 1)]
}

fn main() {
	println('${listed[f32]()[0].x} ${listed[f32]()[0].y}')
	println('${casted[f32]()[0].x} ${casted[f32]()[0].y}')
	println('${wide(f32(3))[0].y} ${wide(f32(3))[1].x}')
}
