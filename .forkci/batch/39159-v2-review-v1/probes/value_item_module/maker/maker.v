module maker

import value { Box }

pub fn get() string {
	b := Box[int]{ x: 6, y: 'k' }
	return '${b.x} ${b.y}'
}
