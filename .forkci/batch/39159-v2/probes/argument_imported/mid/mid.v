module mid

import value { Box }

fn arg(b Box[int]) string {
	return '${b.v} ${b.t}'
}

pub fn f() string {
	return arg(Box[int]{ v: 4, t: 'a' })
}
