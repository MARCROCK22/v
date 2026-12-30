module main

import lib

struct Ban {
	n int
}

fn same(b Ban) Ban {
	return Ban{ n: b.n + 6 }
}

type Act = lib.Bound[fn (Ban) Ban] | lib.Free

fn main() {
	ban := Ban{
		n: 7
	}
	other := Ban{
		n: 1
	}
	bound := lib.Bound[fn (Ban) Ban]{
		proto: same
	}
	println(lib.if_it(Act(bound), other).n)
	println(lib.if_it(Act(lib.Free{}), other).n)
}
