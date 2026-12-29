module main

import m

struct Pair {
	size int
}

fn f(m Pair) int {
	return (m).size
}

fn main() {
	println(f(Pair{3}))
}
