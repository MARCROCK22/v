module re

struct Cache {
	names map[string]int
}

const store = &Cache{}
const util = 'text'
const nums = [1, 2, 3]

pub fn len() int {
	return store.names.len + util.len + nums.len
}
