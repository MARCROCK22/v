module other

import value { Box }

pub fn show() {
	b := Box[int]{
		v: 1
		n: [1, 2, 3]
	}
	println(b.n.len)
}
