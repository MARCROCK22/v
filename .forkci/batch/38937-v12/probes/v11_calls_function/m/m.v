module m

pub enum Kind {
	a
	b = 5
}

fn name() string {
	return 'b'
}

pub struct Box {
pub:
	k int
	v Kind = Kind.from_string(name()) or { Kind.a }
}
