module lib

pub struct Item {
pub:
	n int
}

pub struct Holder[T] {
pub mut:
	value T
}

pub fn (h Holder[T]) names35[U](_ U) string {
	return '${T.name},${U.name}'
}

pub fn (h Holder[T]) name() string {
	return T.name
}

pub type ItemHolder = Holder[Item]

struct Local {
	ItemHolder
}

pub fn inside() string {
	l := Local{}
	return l.names35(1) + ' ' + l.names35[bool](true)
}
