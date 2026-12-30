module one

pub struct Holder[A, B] {
pub:
	a A
	b B
}

pub fn (h Holder[A, B]) names[U]() string {
	return 'one ${A.name},${B.name},${U.name}'
}

pub type Boxed[A, B] = Holder[A, B]
