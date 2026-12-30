module m

pub enum Kind {
	a
	b = 5
}

pub struct Box {
pub:
	k int
	v Kind = Kind.from_string('q') or { Kind.from(5) or { Kind.a } }
}
