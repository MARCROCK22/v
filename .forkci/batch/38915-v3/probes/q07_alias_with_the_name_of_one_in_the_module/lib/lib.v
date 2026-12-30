module lib

pub type Size = i64
pub type Id = string

pub struct Holder[T] {
pub:
	value T
	size  Size
	id    Id
}

pub fn (h Holder[T]) get() T {
	return h.value
}

pub fn (h Holder[T]) all() []T {
	return [h.value]
}

pub fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

pub fn (h Holder[T]) own() string {
	return h.names(h.value) + ' ' + h.names(h.get()) + ' ' + h.names(h.all()[0]) + ' ' + name(h.value)
}

pub fn (h Holder[T]) of_fields() string {
	return h.names(h.size) + ' ' + h.names(h.id) + ' ' + name(h.id) + ' ' + name(h.size)
}

pub fn name[U](_ U) string {
	return U.name
}
