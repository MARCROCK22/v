module main

import value { Box }

fn second() int {
	f := fn () int {
		return Box[int]{ v: 4 }.v
	}
	return f()
}
