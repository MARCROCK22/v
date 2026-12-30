module other

import value { Box }

pub fn show() {
	b := Box[int]{
		v: 1
		n: 300
	}
	println(b.n)
}
