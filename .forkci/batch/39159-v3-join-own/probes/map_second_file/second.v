module main

import value { Box }

fn f() string {
	m := {
		'k': Box[int]{ v: 4, t: 'a' }
	}
	return '${m['k'].v} ${m['k'].t}'
}
