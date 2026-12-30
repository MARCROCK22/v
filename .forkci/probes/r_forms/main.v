module main

import sub.cache
import re

struct Library {
	clear fn (int) int = unsafe { nil }
	twice fn (int) int = unsafe { nil }
	gen   fn (int) int = unsafe { nil }
	res   fn (int) int = unsafe { nil }
	vary  fn (int) int = unsafe { nil }
	str   fn (int) int = unsafe { nil }
	each  fn (int) int = unsafe { nil }
	limit fn (int) int = unsafe { nil }
	make  fn (int) int = unsafe { nil }
}

const from_init = cache.clear('const init')
const from_init2 = cache.limit + 1

struct Def {
	n int = cache.clear('default')
	m int = cache.limit
}

fn run(f fn (string) int) int {
	return f('xyz')
}

fn gen_body[T](x T) string {
	return '${x} ${cache.clear('in generic')} ${cache.limit} ${cache.gen(x)}'
}

fn opt() !int {
	return cache.res('abcd')!
}

fn main() {
	println(re.len())
	println(cache.clear('text'))
	println(cache.twice('text'))
	println(cache.limit)
	println('${cache.limit} ${cache.list} ${cache.list[1]} ${cache.list.len}')
	println(cache.limit.str())
	println(cache.gen(5))
	println(cache.gen[string]('s'))
	println(cache.res('abc') or { -1 })
	println(cache.res('') or { -1 })
	if v := cache.res('abc') {
		println(v)
	}
	println(opt()!)
	println(cache.vary('a', 'b', 'c'))
	println(cache.vary(...['a', 'b']))
	println(cache.str())
	f := cache.clear
	println(f('value'))
	println(run(cache.clear))
	println(cache.each(cache.twice))
	println(cache.Item.make(8).n)
	println(cache.Item{}.n)
	println(cache.Kind.two)
	println(from_init)
	println(from_init2)
	println(Def{})
	println(gen_body(7))
	println(gen_body('q'))
	t := spawn cache.clear('thread')
	println(t.wait())
	defer {
		println(cache.clear('deferred'))
	}
	c := fn (s string) int {
		return cache.clear(s) + 1
	}
	println(c('closure'))
	println([1, 2].map(cache.gen(it)))
	x := if cache.clear('a') == 1 { cache.clear('bb') } else { 0 }
	println(x)
	assert cache.clear('abc') == 3
	mut m := map[string]int{}
	m['k'] = cache.clear('four')
	println(m)
	match cache.clear('mm') {
		cache.limit { println('no') }
		2 { println('two') }
		else { println('else') }
	}
}
