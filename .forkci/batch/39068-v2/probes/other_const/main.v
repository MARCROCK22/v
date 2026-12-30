const scale = 2.5

struct Vec[T] {
	x T
	y T
}

fn vec[T](x T, y T) Vec[T] {
	return Vec[T]{x, y}
}

fn listed[T]() []Vec[T] {
	return [vec(scale, 1.0)]
}

fn main() {
	println(listed[f32]()[0].x)
}
