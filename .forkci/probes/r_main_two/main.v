module main

struct Cache {
	names map[string]int
	limit string = 'field'
	clear fn (int) int = unsafe { nil }
}

fn (c &Cache) len() int {
	return 7
}

const cache = &Cache{
	clear: fn (n int) int {
		return n + 100
	}
}

fn main() {
	println(cache.clear(1))
	println(cache.len())
	println(cache.limit)
	println(use())
}
