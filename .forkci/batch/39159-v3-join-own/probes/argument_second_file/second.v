module main

import value { Box }

fn arg(b Box[int]) string {
	return '${b.v} ${b.t}'
}

fn f() string {
	return arg(Box[int]{ v: 4, t: 'a' })
}
