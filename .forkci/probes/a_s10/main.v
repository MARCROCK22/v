module main

import cache

fn total(a []int) int {
	mut n := 0
	for x in a {
		n += x
	}
	return n
}

fn main() {
	println(cache.clear('text'))
	println(cache)
	println(cache[1])
	println(total(cache))
	y := cache
	println(y.len)
	println('${cache}')
	println(cache == [1, 2])
	show()
}
