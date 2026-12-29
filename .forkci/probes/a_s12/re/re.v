module re

struct Cache {
	clear fn (int) int = unsafe { nil }
}

const cache = &Cache{
	clear: fn (n int) int {
		return n
	}
}

pub fn f() int {
	return cache.clear(3)
}
