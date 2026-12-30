module boxes

pub struct Holder[T] {
pub mut:
	value T
}

pub fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

pub fn (h Holder[T]) kind[U]() string {
	return '${T.name},${U.name}'
}

pub type Boxed[T] = Holder[T]
