module re

struct Cache {
	names map[string]int
}

const cache = &Cache{}

pub fn total() int {
	return cache.names.len
}
