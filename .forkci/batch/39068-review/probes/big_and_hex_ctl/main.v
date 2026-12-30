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
	return [vec(T(5_000_000_000), T(1)), vec(T(0xff), T(0b11))]
}

fn main() {
	println(text(listed[i64]()))
	println(text(listed[u64]()))
	println(text(listed[f64]()))
}
