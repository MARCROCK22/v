module mid

import value { Box }

pub fn f() string {
	l := [Box[int]{ v: 4, t: 'a' }]
	b := l[0]
	return '${b.v} ${b.t}'
}
