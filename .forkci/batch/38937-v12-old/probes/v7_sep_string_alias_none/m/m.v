module m

pub enum Kind {
	a
	b = 5
}

pub type Sort = Kind

pub struct Box {
pub:
	k int
	v Kind = Sort.from_string('b') or { Kind.a }
}
