module m

pub enum Kind {
	a
	b
}

const size = 3

pub struct Inner {
pub:
	a [2]int = [2]int{init: size}
}

pub struct Box {
	Inner
pub:
	s string = Kind.b.str()
}
