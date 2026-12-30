module m

pub enum Kind {
	a
	b = 5
}

pub struct Box {
pub:
	k int
	v Kind = Kind.from_string('b') or { Kind.a }
}

pub struct Outer {
	Box
pub:
	n int
}
