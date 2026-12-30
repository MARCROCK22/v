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
	println(lib.call(Act(lib.Bound[fn (Ban) Ban]{ proto: same }), Ban{ n: 1 }).n)
	println(lib.call(Act(lib.Free{}), Ban{ n: 1 }).n)
}
