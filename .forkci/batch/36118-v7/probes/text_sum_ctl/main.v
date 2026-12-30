module main

import lib

struct Zan {
	n int
}

type Act = lib.Bound[Zan] | lib.Free

fn main() {
	println(lib.sum(Act(lib.Free{}), Zan{ n: 7 }).n)
}
