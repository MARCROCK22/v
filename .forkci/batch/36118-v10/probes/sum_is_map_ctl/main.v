module main

import lib

struct Zan {
	n int
}

type Act = lib.Bound[map[string]Zan] | lib.Free

fn main() {
	ban := Zan{
		n: 7
	}
	other := Zan{
		n: 1
	}
	bound := lib.Bound[map[string]Zan]{
		proto: {
		'a': ban
	}
	}
	_ = other
	println(lib.is_it(Act(bound), ban))
	println(lib.is_it(Act(lib.Free{}), ban))
}
