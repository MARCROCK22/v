module m

pub enum Kind {
	a
	b = 5
}

pub const one = Kind.b

pub struct Box {
pub:
	k int
	cb fn () int = fn () int {
		return 9
	}
	v int = match one {
		.a { 1 }
		.b { 2 }
	}
}
