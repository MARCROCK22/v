module main

import lib

struct Ban {
	n int
}

struct Free {
	n int
}

type Act = lib.Bound[Ban] | Free | []Ban | map[string]Ban

fn main() {
	ban := Ban{
		n: 7
	}
	table := {
		'a': ban
	}
	println(lib.is_form(Act(lib.Bound[Ban]{ proto: ban }), ban))
	println(lib.is_form(Act([ban]), ban))
	println(lib.is_form(Act(table), ban))
	println(lib.is_form(Act(Free{}), ban))
	println(lib.boxed(Act(lib.Bound[Ban]{ proto: ban }), ban).n)
}
