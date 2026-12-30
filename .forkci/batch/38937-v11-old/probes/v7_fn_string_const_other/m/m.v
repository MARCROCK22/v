module m

pub enum Kind {
	a
	b = 5
}

pub const text = 'b'

pub struct Box {
pub:
	k int
	cb fn () int = fn () int {
		return 9
	}
	v Kind = Kind.from_string(text) or { Kind.a }
}
