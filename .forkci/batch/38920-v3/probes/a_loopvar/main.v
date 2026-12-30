module main

import m

struct Pair {
	size int
}

fn one() ?Pair {
	return Pair{5}
}

fn main() {
	for m in [Pair{3}] { println((m).size) }
	if m := one() { println((m).size) }
}
