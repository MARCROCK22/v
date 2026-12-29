module main

import lib

struct Ban {
	n int
}

struct Good {
	reason string
}

fn (mut g Good) check() ! {
}

struct Parent {
	child Ban
	arr   []Ban
	ptr   &Ban = unsafe { nil }
	opt   ?Ban
	mp    map[string]Ban
	good  Good
	lb    lib.Ban
}

type Either = Ban | Good | lib.Ban

fn main() {
	println(lib.guards(Parent{}))
	println(lib.direct(Ban{}))
	println(lib.direct(Good{}))
	println(lib.direct(lib.Ban{}))
	println(lib.variants(Either(Ban{})))
}
