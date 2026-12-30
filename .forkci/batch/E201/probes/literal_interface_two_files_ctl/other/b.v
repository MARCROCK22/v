module other

import value { Box }

pub fn show() {
	b := Box[int]{
		v: 1
		n: value.Square{}
	}
	println(b.n.area())
}
