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

const only = [ver_a, ver_b]
const ver_a = 0
const ver_b = 1

pub fn pick(names []string) string {
	mut s := ''
	for index in only {
		s += names[index]
	}
	return s
}

pub fn use() int {
	mut n := cache.limit + limit + word.len + conv(1)
	for x in nums {
		n += x + nums[0]
	}
	return n
}
