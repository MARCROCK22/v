module mid

import value { Box }

pub fn f() string {
	return '${Box[int]{ v: 4, t: 'a' }.v} ${Box[int]{ v: 4, t: 'a' }.t}'
}
