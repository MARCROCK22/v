module main

import re { cache, items, limit, text }
import re2

fn g[T](x T) string {
	return '${x} ${limit} ${text} ${text.len} ${cache.hi()} ${items.len} ${items}'
}

const sum = limit + 1

struct D {
	n int    = limit
	t string = text
}

fn main() {
	println(re2.total())
	println(limit + 1)
	println(text + '!')
	println(text.len)
	println(cache.hi())
	println(cache.name)
	println(items[1])
	mut c := items.clone()
	c << 4
	println(c)
	println(g(1))
	println(sum)
	println(D{})
	for i in items {
		print(i)
	}
	println('')
	a := [limit]int{}
	println(a.len)
	println(match 5 {
		limit { 'limit' }
		else { 'else' }
	})
}
