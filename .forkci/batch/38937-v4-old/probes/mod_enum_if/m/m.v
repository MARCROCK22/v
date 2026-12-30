module m

pub enum Kind {
	a
	b
}

const size = 3

pub struct Box {
pub:
	k int
	v Kind = if size > 2 { Kind.b } else { .a }
}
