module main

import lib

struct Ban {
	n int
}

type Act = lib.Bound[Ban] | lib.Free

fn main() {
	println(lib.sum(Act(lib.Free{}), Ban{ n: 7 }).n)
}
