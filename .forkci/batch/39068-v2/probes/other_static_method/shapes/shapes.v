module shapes

pub struct Vec[T] {
pub:
	x T
	y T
}

pub fn vec[T](x T, y T) Vec[T] {
	return Vec[T]{x, y}
}

pub fn sum[T](parts ...T) Vec[T] {
	mut total := T(0)
	for p in parts {
		total += p
	}
	return Vec[T]{total, T(parts.len)}
}

pub fn half[T](x T) T {
	return x / 2
}

pub fn Vec.same[T](x T) Vec[T] {
	return Vec[T]{x, x}
}
