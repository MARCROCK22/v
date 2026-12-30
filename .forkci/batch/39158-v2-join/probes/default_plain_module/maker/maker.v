module maker

import value { Box }

pub struct S {
pub:
	n int = Box[int]{ v: 3 }.v
}
