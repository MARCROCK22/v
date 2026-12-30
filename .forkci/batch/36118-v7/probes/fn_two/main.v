module main

import lib

struct Ban {
	n int
}

fn same(b Ban) Ban {
	return Ban{ n: b.n + 6 }
}

type Act = lib.Bound[fn (Ban) Ban] | lib.Bound[fn (lib.Ban) lib.Ban]

fn main() {
	println(lib.which(Act(lib.Bound[fn (Ban) Ban]{ proto: same }), Ban{}))
	println(lib.which(Act(lib.Bound[fn (lib.Ban) lib.Ban]{ proto: lib.own }), Ban{}))
}
