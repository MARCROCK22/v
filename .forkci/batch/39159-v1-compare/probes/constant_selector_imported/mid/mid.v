module mid

import value { Box }

const number = Box[int]{ v: 4, t: 'a' }.v

pub fn f() string {
	return '${number} a'
}
