module mid

import value { Box }

pub fn each[T](l []Box[T], f fn (Box[T]) int) int {
	mut s := 0
	for b in l {
		s += f(b)
	}
	return s
}
