module m

pub enum Kind {
	a
	b = 5
}

pub fn Kind.pick(n int) Kind {
	return if n > 0 { Kind.b } else { Kind.a }
}

pub struct Box {
pub:
	k int
	v Kind = Kind.pick(1)
}
