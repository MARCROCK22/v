struct Vec[T] {
	x T
	y T
}

fn vec[T](x T, y T) Vec[T] {
	return Vec[T]{x, y}
}

fn listed[T]() []Vec[T] {
	return [vec(1.0, 2.5), vec(3.0, 4.5)]
}

fn main() {
	println(listed[f32]())
	println(listed[f64]())
	mut sum := f32(0)
	for v in listed[f32]() {
		sum += v.x + v.y
	}
	println(sum)
}
