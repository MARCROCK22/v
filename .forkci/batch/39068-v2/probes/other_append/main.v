struct Vec[T] {
	x T
}

fn vec[T](x T) Vec[T] {
	return Vec[T]{x}
}

fn grown[T]() []Vec[T] {
	mut a := []Vec[T]{}
	a << vec(1.5)
	return a
}

fn main() {
	println(grown[f32]()[0].x)
}
