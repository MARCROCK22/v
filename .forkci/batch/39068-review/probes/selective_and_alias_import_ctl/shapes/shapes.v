module shapes

pub struct Vec[T] {
pub:
	x T
	y T
}

pub fn vec[T](x T, y T) Vec[T] {
	return Vec[T]{x, y}
}

pub fn listed[T]() []Vec[T] {
	return [vec(T(1.0), T(2.5))]
}
