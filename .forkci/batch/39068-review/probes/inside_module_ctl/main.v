module main

import shapes

struct Vec[T] {
	other string
	x     T
}

fn vec[T](x T, y T) Vec[T] {
	return Vec[T]{'main ${y}', x}
}

fn listed[T]() []Vec[T] {
	return [vec(T(3.0), T(4.5))]
}

fn main() {
	println(shapes.listed[f32]()[0].y)
	println(shapes.listed[f64]()[0].y)
	println('${listed[f32]()[0].other} ${listed[f32]()[0].x}')
}
