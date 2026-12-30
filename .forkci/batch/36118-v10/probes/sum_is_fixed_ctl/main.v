module main

import lib

struct Zan {
	n int
}

type Act = lib.Bound[[2]Zan] | lib.Free

fn main() {
	ban := Zan{
		n: 7
	}
	other := Zan{
		n: 1
	}
	bound := lib.Bound[[2]Zan]{
		proto: [ban, ban]!
	}
	_ = other
	println(lib.is_it(Act(bound), ban))
	println(lib.is_it(Act(lib.Free{}), ban))
}
