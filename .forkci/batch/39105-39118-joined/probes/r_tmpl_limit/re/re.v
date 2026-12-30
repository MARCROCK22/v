module re

struct Cache {
	limit string = 'private'
}

const cache = Cache{}

pub fn total() int {
	return cache.limit.len
}
