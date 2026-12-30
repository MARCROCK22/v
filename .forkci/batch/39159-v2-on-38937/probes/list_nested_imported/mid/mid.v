module mid

import value { Box }

pub fn f() string {
	l := [[Box[int]{ v: 4, t: 'a' }]]
	return '${l[0][0].v} ${l[0][0].t}'
}
