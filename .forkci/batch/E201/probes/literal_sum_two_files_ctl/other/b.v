module other

import value { Box }

pub fn show() {
	b := Box[int]{
		v: 1
		n: 'text'
	}
	println(b.n is string)
}
