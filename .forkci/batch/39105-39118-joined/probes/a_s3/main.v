module main

import cache
import re

struct Library {
	clear fn (int) int = unsafe { nil }
}

const lib = Library{ clear: fn (n int) int { return n + 10 } }

fn main() {
	println(lib.clear(1))
	println(re.run())
	println(cache.clear('text'))
}
