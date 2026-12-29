module main

import cache
import re

struct Library {
	clear fn (int) int = unsafe { nil }
}

fn main() {
	l := Library{
		clear: fn (n int) int {
			return n
		}
	}
	println((cache.clear('text') or { 0 }) + re.len() + l.clear(0))
}
