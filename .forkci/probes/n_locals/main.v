module main

import re

struct S {
	limit int
	word  string
	nums  []int
}

fn sum(nums []int) int {
	mut n := 0
	for x in nums {
		n += x
	}
	return n + nums.len
}

fn (s S) all(limit int) string {
	return '${s.limit} ${limit} ${s.word} ${s.nums.len}'
}

fn main() {
	println(re.use())
	limit := 3
	word := 'local'
	nums := [1, 2]
	println('${limit} ${word} ${word.len} ${nums} ${nums[1]} ${sum(nums)}')
	println(S{ limit: 4, word: 'f', nums: nums }.all(5))
	cb := fn [limit, nums] (word string) string {
		return '${limit} ${nums.len} ${word.to_upper()}'
	}
	println(cb('x'))
	for i, cache in nums {
		println(i + cache)
	}
	if word.contains('priv') {
		println('wrong')
	}
	conv := fn (n int) int {
		return n + 1
	}
	println(conv(1))
	println(1 << limit)
	match 3 {
		limit { println('three') }
		else { println('else') }
	}
}
