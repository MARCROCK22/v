module lib

pub struct Loop {
pub:
	reason string
}

pub fn first[T](v T) T {
	return v
}

pub fn list[T](v T) []T {
	return [v]
}

pub struct Box[T] {
pub:
	v T
}

pub fn box[T](v T) Box[T] {
	return Box[T]{
		v: v
	}
}
