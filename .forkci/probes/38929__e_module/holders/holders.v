module holders

pub struct Holder[T] {
pub:
	value T
}

pub fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

pub fn inside[A](a A) string {
	h := Holder[string]{
		value: 'q'
	}
	return h.names[string, A](a)
}
