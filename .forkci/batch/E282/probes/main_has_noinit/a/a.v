module a

pub struct Box[T] {
pub:
	value T
}

pub fn make[T](v T) Box[T] {
	return Box[T]{
		value: v
	}
}
