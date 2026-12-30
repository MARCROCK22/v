module re

struct Cache {
mut:
	names map[string]int
}

const cache = &Cache{}

pub fn len() int {
	return cache.names.len
}
