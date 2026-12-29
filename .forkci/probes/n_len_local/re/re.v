module re

struct Box {
	limit int = 1111
	names []string
}

const cache = Box{}
const limit = 500
const word = 'private'
const nums = [9, 9, 9, 9]
const conv = fn (n int) int {
	return n * 300
}

pub fn use() int {
	mut n := cache.limit + limit + word.len + conv(1)
	for x in nums {
		n += x + nums[0]
	}
	return n
}
