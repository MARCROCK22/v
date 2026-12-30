module m

pub enum Kind {
	a
	b
}

pub struct Box {
pub:
	k int
	v Kind = Kind.from(1) or { .a }
}
