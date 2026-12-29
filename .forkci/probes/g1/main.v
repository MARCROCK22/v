module main

import lib

type Al = []int

struct Holder {
	f Al
}

fn main() {
	println(lib.tests(Al([1])))
}
