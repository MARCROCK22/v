module main

import other

struct Cache {
	names map[string]int
	clear fn (int) int = unsafe { nil }
}

const cache = &Cache{
	clear: fn (n int) int {
		return n + 100
	}
}

fn main() {
	println(cache.clear(1))
	println(other.run())
	println(other.gen('x'))
	println(other.D{}.n)
	println(other.c)
}
