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
	cb fn () int = fn () int {
		return 9
	}
	v int = number(Kind.from_string('b') or { Kind.a })
}
