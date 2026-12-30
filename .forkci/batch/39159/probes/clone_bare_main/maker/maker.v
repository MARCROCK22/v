module maker

import value { Box }

pub fn pick[T](v T) T {
	return Box[T]{ v: v }.v
}
