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
	println(lib.as_it(Act(bound), other).n)
}
