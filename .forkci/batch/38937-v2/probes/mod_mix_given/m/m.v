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
pub:
	a [2]int = [2]int{init: size}
	b []int = [1].map(it + size)
	s string = Kind.b.str()
}
