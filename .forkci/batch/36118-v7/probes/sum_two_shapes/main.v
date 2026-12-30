module main

import lib

struct Ban {
	n int
}

type Act = lib.Bound[Ban] | lib.Bound[[2]Ban] | lib.Bound[?Ban]

fn main() {
	ban := Ban{
		n: 7
	}
	println(lib.which(Act(lib.Bound[Ban]{ proto: ban }), ban))
	println(lib.which(Act(lib.Bound[[2]Ban]{ proto: [ban, ban]! }), ban))
	println(lib.which(Act(lib.Bound[?Ban]{ proto: ban }), ban))
}
