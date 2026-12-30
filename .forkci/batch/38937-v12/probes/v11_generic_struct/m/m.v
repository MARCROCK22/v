module m

pub enum Kind {
	a
	b = 5
}

pub struct Box[T] {
pub:
	k T
	v Kind = Kind.from_string('b') or { Kind.a }
}
