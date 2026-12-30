module m

pub enum Kind {
	a
	b = 5
}

pub type Sort = Kind

pub struct Box {
pub:
	k int
	cb fn () int = fn () int {
		return 9
	}
	v Kind = Sort.from_string('b') or { Kind.a }
}
