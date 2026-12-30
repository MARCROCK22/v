module main

import value { Box }

fn f() string {
	b := &Box[int]{ v: 4, t: 'a' }
	return '${b.v} ${b.t}'
}
