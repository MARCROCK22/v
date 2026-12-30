module other

import value { Box }

pub fn make[T]() &T {
	return &T{}
}

pub fn own() string {
	b := Box[int]{ x: 5, y: 'o' }
	return '${b.x} ${b.y}'
}
