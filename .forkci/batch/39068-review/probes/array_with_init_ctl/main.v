struct Vec[T] {
	x T
	y T
}

fn vec[T](x T, y T) Vec[T] {
	return Vec[T]{x, y}
}

fn text[T](list []Vec[T]) string {
	return list.map('${it.x}/${it.y}').join(' ')
}

fn listed[T]() []Vec[T] {
	return []Vec[T]{len: 2, init: vec(T(1.0), T(2.5))}
}

fn main() {
	println(text(listed[f32]()))
	println(text(listed[f64]()))
}
