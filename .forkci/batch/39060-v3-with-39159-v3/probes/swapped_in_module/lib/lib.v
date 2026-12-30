module lib

pub struct Pair[A, B] {
pub mut:
	a A
	b B
}

pub fn (p Pair[A, B]) names[U]() string {
	return '${A.name},${B.name},${U.name}'
}

pub fn (p Pair[A, B]) with[U](_ U) string {
	return '${A.name},${B.name},${U.name}'
}

pub fn (p &Pair[A, B]) by_pointer[U]() string {
	return '${A.name},${B.name},${U.name}'
}

pub fn (mut p Pair[A, B]) by_mut[U](_ U) string {
	return '${A.name},${B.name},${U.name}'
}

pub fn (p Pair[A, B]) first[U]() A {
	return p.a
}
