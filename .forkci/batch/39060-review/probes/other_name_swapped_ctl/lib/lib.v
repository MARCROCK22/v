module lib

pub struct Pair[A, B] {
pub:
	a A
	b B
}

pub fn (p Pair[A, B]) names[U]() string {
	return '${A.name},${B.name},${U.name}'
}

pub fn (p Pair[A, B]) with[U](_ U) string {
	return '${A.name},${B.name},${U.name}'
}
