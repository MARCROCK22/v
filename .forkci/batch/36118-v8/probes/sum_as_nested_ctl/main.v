module main

import lib

struct Zan {
	n int
}

type Act = lib.Bound[lib.Bound[Zan]] | lib.Free

fn main() {
	ban := Zan{
		n: 7
	}
	other := Zan{
		n: 1
	}
	bound := lib.Bound[lib.Bound[Zan]]{
		proto: lib.Bound[Zan]{
		proto: ban
	}
	}
	println(lib.as_it(Act(bound), other).n)
}
