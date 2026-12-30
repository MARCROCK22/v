module m

pub enum Kind {
	a
	b = 5
}

pub const one = Kind.b

pub fn same() bool {
	return one == Kind.b
}
