module re

struct Cache {
	len int = 3
}

const cache = Cache{}

pub fn len() int {
	return cache.len
}
