module re

pub struct Cache {
pub mut:
	names map[string]int
	clear fn (string) int = unsafe { nil }
	limit string = 'private'
	list  []string
}

const cache = &Cache{ list: ['p'], clear: fn (s string) int { return 99 } }

pub fn (c &Cache) twice(s string) int {
	return 1000
}

pub fn (c Cache) str() string {
	return 'private cache'
}

pub fn len() int {
	return cache.names.len
}
