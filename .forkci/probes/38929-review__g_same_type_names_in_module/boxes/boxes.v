module boxes

pub struct Item {}

pub struct Box[T] {
pub:
	value T
}

pub fn (b Box[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}
