module main

import cache as store
import cache as util
import cache as nums
import re

struct L {
	clear    fn (int) int = unsafe { nil }
	contains fn (int) int = unsafe { nil }
	first    fn (int) int = unsafe { nil }
	to_upper fn (int) int = unsafe { nil }
	len      fn (int) int = unsafe { nil }
}

fn main() {
	println(re.len())
	println(store.clear('text'))
	println(store.contains('a'))
	println(util.contains('a'))
	println(util.to_upper())
	println(util.len())
	println(nums.contains('1'))
	println(nums.first())
	println(nums.len())
}
