module lib

pub type Id = string

pub type Ids = []Id

pub struct Holder[T] {
pub:
	value T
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

pub fn lists[U](_ [][]U) string {
	return U.name
}

pub fn list[U](_ []U) string {
	return U.name
}

pub fn first[U](x [][]U) U {
	return x[0][0]
}

// The calls are in this module, the types can be the ones of another.
pub fn lists_inside[T](h Holder[T]) string {
	return lists(h.all())
}

pub fn names_inside[T](h Holder[T]) string {
	return h.names(h.get())
}
