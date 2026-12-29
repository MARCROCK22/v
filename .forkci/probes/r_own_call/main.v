module main

import re

fn triple(n int) int {
	return n * 3
}

fn main() {
	println(re.len())
	println(triple(4))
	println([1, 2].map(triple(it)))
}
