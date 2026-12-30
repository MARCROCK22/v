module re

struct Cache {
	limit int = 1111
}

const cache = Cache{}

pub fn total() int {
	return cache.limit
}
