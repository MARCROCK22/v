module mid

import value { Box }

pub fn f() string {
	g := fn () Box[int] {
		return Box[int]{ v: 4, t: 'a' }
	}
	return '${g().v} ${g().t}'
}
