module maker

import value { Crate }

pub fn get() string {
	b := Crate[int]{ x: 6, y: 'k' }
	return '${b.x} ${b.y}'
}
