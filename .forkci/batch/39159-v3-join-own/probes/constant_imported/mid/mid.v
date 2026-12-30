module mid

import value { Box }

const box = Box[int]{ v: 4, t: 'a' }

pub fn f() string {
	return '${box.v} ${box.t}'
}
