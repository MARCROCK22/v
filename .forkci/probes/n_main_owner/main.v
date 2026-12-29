module main

import other

const triple = fn (n int) int {
	return n * 300
}
const limit = 7
const cache = 'abc'

fn main() {
	println('${triple(1)} ${limit} ${cache.len} ${cache.contains('a')}')
	println(other.run())
}
