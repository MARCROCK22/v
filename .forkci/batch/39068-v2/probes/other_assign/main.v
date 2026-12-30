struct Vec[T] {
mut:
	x T
}

fn vec[T](x T) Vec[T] {
	return Vec[T]{x}
}

fn set[T]() Vec[T] {
	mut a := Vec[T]{}
	a = vec(1.5)
	return a
}

fn main() {
	println(set[f32]().x)
}
