module main

import cache
import re

fn main() {
	println(cache.clear('text'))
	println(cache.clone())
	println(cache.first())
	println(cache.index(4))
	println(cache.contains(4))
	println(cache.str())
	println(cache.delete(4))
	println(cache.keys())
	println(cache.wait())
	println(cache.pop())
	println(re.len())
}
