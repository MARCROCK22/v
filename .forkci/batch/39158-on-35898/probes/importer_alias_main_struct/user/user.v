module user

import mid { Box }

pub fn f() int {
	b := Box[int](mid.A[int]{
		x: 4
	})
	return b.x + make().x
}

fn make() Box[int] {
	return mid.A[int]{
		x: 5
	}
}
