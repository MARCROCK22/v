module m

pub enum Kind {
	a
	b = 5
}

pub struct Circle {
pub:
	q Kind = Kind.b
}

pub struct Box {
pub mut:
	k int
	v []Circle = []Circle{len: 2}
}
