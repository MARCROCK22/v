module other

pub struct Box[T] {
pub:
	v T
}

pub struct TwinBox[T] {
pub:
	v T
}

pub fn (b Box[T]) str() string {
	return 'other ${b.v}'
}

pub fn text[T](v T) string {
	return '${v}'
}
