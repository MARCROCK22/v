module main

import cache

fn main() {
	println(cache.clear('text'))
	println(cache.clone())
	x := cache.clone()
	println(typeof(x).name)
	println(cache.first)
	show()
}
