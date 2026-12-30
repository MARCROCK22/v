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

fn listed[T]() []Vec[T] {
	return [vec(same(1.5), 1.0)]
}

fn main() {
	println(listed[f32]()[0].x)
}
