module main

import lib

struct St {
	n int
}

type Al = []int

struct Ge[T] {
	z T
}

fn main() {
	println(lib.clo([St{ n: 1 }]!, fn (s [1]St) string { return s.str() }))
}
