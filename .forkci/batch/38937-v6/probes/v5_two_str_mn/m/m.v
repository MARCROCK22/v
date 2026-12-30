module m

pub enum Kind {
	a
	b = 5
}

pub struct Box {
pub:
	k int
	cb fn () int = fn () int {
		return 9
	}
	v string = Kind.b.str() + int(Kind.b).str()
}
