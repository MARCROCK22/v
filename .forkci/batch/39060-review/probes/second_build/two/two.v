module two

pub struct Holder[A, B] {
pub:
	a A
	b B
}

pub fn (h Holder[A, B]) names[U]() string {
	return 'two ${A.name},${B.name},${U.name}'
}

pub type Boxed[A, B] = Holder[B, A]
