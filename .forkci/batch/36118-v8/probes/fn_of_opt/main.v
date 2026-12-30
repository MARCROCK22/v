module main

import lib

struct Ban {
	n int
}

fn same(b Ban) Ban {
	return Ban{ n: b.n + 6 }
}

type Act = lib.Bound[fn (?Ban) []Ban] | lib.Free

fn main() {
	bound := lib.Bound[fn (?Ban) []Ban]{
		proto: fn (b ?Ban) []Ban {
			return []Ban{}
		}
	}
	println(lib.is_it(Act(bound), Ban{}))
	println(lib.is_it(Act(lib.Free{}), Ban{}))
}
