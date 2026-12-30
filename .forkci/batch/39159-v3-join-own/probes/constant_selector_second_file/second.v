module main

import value { Box }

const number = Box[int]{ v: 4, t: 'a' }.v

fn f() string {
	return '${number} a'
}
