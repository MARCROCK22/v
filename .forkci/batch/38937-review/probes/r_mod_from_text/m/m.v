module m

pub enum Kind {
	a
	b = 5
}

pub struct Box {
pub:
	k int
	v Kind = Kind.from('b') or { Kind.a }
}
