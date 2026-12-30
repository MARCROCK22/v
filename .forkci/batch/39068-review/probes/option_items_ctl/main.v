struct Vec[T] {
	x T
	y T
}

fn vec[T](x T, y T) Vec[T] {
	return Vec[T]{x, y}
}

fn listed[T]() []?Vec[T] {
	return [?Vec[T](none), vec(T(1.0), T(2.5))]
}

fn main() {
	a := listed[f32]()[1] or { panic('none') }
	println(a.y)
	b := listed[f64]()[1] or { panic('none') }
	println(b.y)
}
