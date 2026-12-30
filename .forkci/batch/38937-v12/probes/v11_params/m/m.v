module m

pub enum Kind {
	a
	b = 5
}

@[params]
pub struct Box {
pub:
	k int
	v Kind = Kind.from_string('b') or { Kind.a }
}

pub fn show(b Box) int {
	return int(b.v)
}
