module main

import lib

struct Ban {
	n int
}

type Act = lib.Bound[[2]Ban] | lib.Free

fn main() {
	ban := Ban{
		n: 7
	}
	other := Ban{
		n: 1
	}
	bound := lib.Bound[[2]Ban]{
		proto: [ban, ban]!
	}
	println(lib.if_it(Act(bound), other).n)
	println(lib.if_it(Act(lib.Free{}), other).n)
}
