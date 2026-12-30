struct Vec[T] {
	x T
	y T
}

fn vec[T](x T, y T) Vec[T] {
	return Vec[T]{x, y}
}

fn pair[T]() [2]Vec[T] {
	return [vec(1.0, 2.5), vec(3.0, 4.5)]!
}

fn main() {
	a := pair[f32]()
	println('${a[0].x} ${a[0].y} ${a[1].x} ${a[1].y}')
	b := pair[f64]()
	println('${b[0].x} ${b[0].y} ${b[1].x} ${b[1].y}')
}
