module n

pub enum Kind {
	b = 3
	a
}

pub struct Box {
pub:
	k int
	cb fn () int = fn () int {
		return 9
	}
	v Kind = Kind.b
}
