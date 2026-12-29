module main

import cache

fn main() {
	println(cache + '!')
	println(cache == 'abc')
	println('${cache}')
	s := cache
	println(s.len)
	println(cache[0])
	println(cache[1..])
	show()
}
