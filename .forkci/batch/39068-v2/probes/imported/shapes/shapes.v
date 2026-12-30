module shapes

pub struct Vec[T] {
pub:
	x T
	y T
}

pub fn vec[T](x T, y T) Vec[T] {
	return Vec[T]{x, y}
}

pub fn unit[T]() []Vec[T] {
	return [vec(1.0, 0.0), vec(0.0, 1.0)]
}
