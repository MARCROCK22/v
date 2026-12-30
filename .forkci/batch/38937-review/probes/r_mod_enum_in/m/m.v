module m

pub enum Kind {
	a
	b = 5
}

const one = Kind.b

pub struct Box {
pub:
	k int
	v bool = one in [.a, .b]
}
