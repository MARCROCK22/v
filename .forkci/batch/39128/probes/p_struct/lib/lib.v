module lib

pub struct Own {
pub:
	n int
}

pub fn Own.new() Own {
	return Own{4}
}

pub fn f[T]() T {
	return T.new()
}
