module main

import lib

struct Zan {
	n int
}

type Act = lib.Bound[Zan] | lib.Bound[[2]Zan] | lib.Bound[?Zan]

fn main() {
	ban := Zan{
		n: 7
	}
	println(lib.which(Act(lib.Bound[Zan]{ proto: ban }), ban))
	println(lib.which(Act(lib.Bound[[2]Zan]{ proto: [ban, ban]! }), ban))
	println(lib.which(Act(lib.Bound[?Zan]{ proto: ban }), ban))
}
