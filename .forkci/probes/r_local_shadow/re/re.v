module re

pub struct Cache {
	names map[string]int
}

const cache = &Cache{}
const words = ['p', 'q']

pub fn total() int {
	return cache.names.len + words.len
}
