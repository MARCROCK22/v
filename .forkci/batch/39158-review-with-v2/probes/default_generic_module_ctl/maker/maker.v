module maker

import value { Box }

pub struct S[T] {
pub:
	w T
	n int = Box[int]{ v: 3 }.v
}
