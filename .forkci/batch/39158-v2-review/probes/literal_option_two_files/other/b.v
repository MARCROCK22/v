module other

import value { Box }

pub fn show() {
	b := Box[int]{
		v: 1
		n: 5
	}
	println(b.n or { 0 })
}
