module m

pub enum Kind {
	a
	b = 5
}

pub const items = [1]

pub struct Box {
pub:
	k int
	v int = items[9] or { int(Kind.b) }
}
