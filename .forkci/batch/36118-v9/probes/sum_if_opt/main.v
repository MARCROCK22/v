module main

import lib

struct Ban {
	n int
}

type Act = lib.Bound[?Ban] | lib.Free

fn main() {
	ban := Ban{
		n: 7
	}
	other := Ban{
		n: 1
	}
	bound := lib.Bound[?Ban]{
		proto: ?Ban(ban)
	}
	println(lib.if_it(Act(bound), other).n)
	println(lib.if_it(Act(lib.Free{}), other).n)
}
