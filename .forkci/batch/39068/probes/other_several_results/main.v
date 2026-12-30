struct Vec[T] {
	x T
}

fn vec[T](x T) Vec[T] {
	return Vec[T]{x}
}

fn both[T]() (Vec[T], int) {
	return vec(1.5), 2
}

fn main() {
	a, b := both[f32]()
	println('${a.x} ${b}')
}
