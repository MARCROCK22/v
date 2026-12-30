module m

pub enum Kind {
	a
	b = 5
}

pub struct Box {
pub:
	k int
	v Kind = Kind.from(1) or { Kind.b }
}
