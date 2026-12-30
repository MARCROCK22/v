struct Vec[T] {
	x T
	y T
}

fn vec[T](x T, y T) Vec[T] {
	return Vec[T]{x, y}
}

fn boxed[T](x T, y T) &Vec[T] {
	return &Vec[T]{x, y}
}

fn listed[T]() []&Vec[T] {
	return [boxed(1.0, 2.5)]
}

fn main() {
	println(listed[f32]()[0].y)
}
