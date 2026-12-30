module m

pub enum Kind {
	a
	b = 5
}

pub fn number(k Kind) int {
	return int(k) + 1
}

pub struct Box {
pub:
	k int
	v int = number(Kind.from_string('b') or { Kind.a })
}
