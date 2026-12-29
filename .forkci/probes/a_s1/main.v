module main

import cache
import re

fn main() {
	println(cache.clear('text'))
	println(cache.str())
	println(re.cache.clear(1))
	println(re.cache.size())
	println(re.arr.contains(2))
	println(re.arr.clone())
}
