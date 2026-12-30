module main

import cache { clear, twice, inc, triple }
import re

struct L {
	clear fn (int) int = unsafe { nil }
	inc   fn (int) int = unsafe { nil }
}

fn run(f fn (int) int) int {
	return f(10)
}

fn g[T](x T) string {
	f := inc
	h := triple
	return '${x} ${clear('abc')} ${twice(4)} ${inc(1)} ${f(1)} ${triple(2)} ${h(2)} ${run(inc)} ${run(triple)} ${run(twice)}'
}

fn main() {
	println(re.len())
	println(clear('text'))
	println(twice(4))
	println(inc(4))
	println(triple(4))
	f := inc
	println(f(1))
	h := triple
	println(h(1))
	println(run(inc))
	println(run(triple))
	println(run(twice))
	println([1, 2].map(inc))
	println([1, 2].map(triple(it)))
	println(g(1))
	println(g('s'))
}
