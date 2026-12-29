module main

import cache as c
import re

struct Library {
	clear fn (int) int = unsafe { nil }
}

fn main() {
	l := Library{ clear: fn (n int) int { return n } }
	println(c.clear('text'))
	println(c.clone())
	println(c.str())
	println(re.len() + l.clear(0))
}
