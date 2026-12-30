module m

pub enum Kind {
	a
	b = 5
}

pub fn Kind.from_string(s string) ?Kind {
	return if s == 'q' { Kind.b } else { none }
}

pub struct Box {
pub:
	k int
	v Kind = Kind.from_string('q') or { Kind.a }
}
