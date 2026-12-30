module lib

pub struct Item {
pub:
	n int
}

pub struct Holder[T] {
pub mut:
	value T
}

pub fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

pub fn (h Holder[T]) name() string {
	return T.name
}

pub struct Outer[T] {
	Holder[T]
}

pub struct Rev[A, B] {
	Holder[B]
	a A
}

pub struct Items[T] {
	Holder[Item]
	extra T
}

pub fn from_lib() string {
	o := Outer[Item]{}
	r := Rev[string, Item]{}
	return o.names(1) + ' ' + o.names[int](1) + ' ' + r.names(1)
}
