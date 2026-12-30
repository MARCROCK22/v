module m

pub enum Kind {
	a
	b = 5
}

pub type Look = Kind | string

pub struct Box {
pub:
	k int
	cb fn () int = fn () int {
		return 9
	}
	v Look = Kind.b
}
