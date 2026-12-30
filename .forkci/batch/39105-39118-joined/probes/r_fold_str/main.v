module main

import util
import re

fn main() {
	println(re.total())
	println(util.contains('a'))
	println(util.to_upper())
	println(util.repeat(2))
	println(util.split(','))
	println(util.index('b') or { -1 })
	println(util.replace('a', 'z'))
	println(util.starts_with('a'))
}
