module lib

pub type Id = int

pub struct Holder[T] {
pub mut:
	value T
}

pub fn (h Holder[T]) name() string {
	return T.name
}

pub fn (h Holder[T]) get() T {
	return h.value
}

pub fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

pub type IdHolder = Holder[Id]

pub fn (h IdHolder) own() string {
	return 'own ' + h.name()
}

pub fn from_lib() string {
	h := IdHolder{
		value: 3
	}
	return h.name() + ' ' + h.names(true) + ' ' + h.names[bool](true)
}
