module mid

import value { Box }

pub fn f() string {
	m := {
		'k': Box[int]{ v: 4, t: 'a' }
	}
	return '${m['k'].v} ${m['k'].t}'
}
