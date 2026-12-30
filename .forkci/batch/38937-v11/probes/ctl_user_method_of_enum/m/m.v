module m

pub enum Kind {
	a
	b = 5
}

pub fn Kind.from_string(n int) Kind {
	return if n == 5 { Kind.b } else { Kind.a }
}

pub struct Box {
pub:
	k int
	v Kind = Kind.from_string(5)
}
