module mid

import value { Box }

pub fn f() string {
	l := []Box[int]{len: 2, init: Box[int]{ v: 4, t: 'a' }}
	return '${l[1].v} ${l[1].t}'
}
