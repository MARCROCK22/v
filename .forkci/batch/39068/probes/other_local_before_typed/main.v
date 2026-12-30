struct Vec[T] {
	x T
	y T
}

fn vec[T](x T, y T) Vec[T] {
	return Vec[T]{x, y}
}

fn local[T](y T) T {
	v := vec(1, y)
	return v.y
}

fn main() {
	println(local(f32(2.5)))
	println(local(u8(200)))
}
