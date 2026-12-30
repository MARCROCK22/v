struct Vec[T] {
	x T
}

fn vec[T](x T) Vec[T] {
	return Vec[T]{x}
}

fn listed() []Vec[f32] {
	return [vec(1.5)]
}

fn main() {
	println(listed()[0].x)
}
