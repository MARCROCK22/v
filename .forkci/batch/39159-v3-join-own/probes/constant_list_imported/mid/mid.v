module mid

import value { Box }

const boxes = [Box[int]{ v: 4, t: 'a' }]

pub fn f() string {
	return '${boxes[0].v} ${boxes[0].t}'
}
