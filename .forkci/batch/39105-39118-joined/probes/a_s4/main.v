module main

import cache
import re

fn f(cache []int) int { return cache.clone().len }

fn main() {
	println(f([1, 2]))
	println(re.len())
	println(cache.clear('text'))
}
