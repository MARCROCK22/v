module maker

import value { Box }

pub struct H[T] {
pub:
	k int = 8
	w T
}

pub struct S {
pub:
	h H[int]
	n int = Box[int]{ v: 3 }.v
}
