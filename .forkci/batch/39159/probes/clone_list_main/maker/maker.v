module maker

import value { Box }

pub fn pick[T](v T) T {
	l := [Box[T]{ v: v }]
	return l[0].v
}
