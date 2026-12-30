module main

import value { Box }

const box = Box[int]{ v: 4, t: 'a' }

fn f() string {
	return '${box.v} ${box.t}'
}
