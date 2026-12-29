module main

import cache
import re

struct L {
	clear fn (int) int = unsafe { nil }
	limit int
}

fn page(xs []string) string {
	return $tmpl('t.txt')
}

fn main() {
	println(re.total())
	println(page(['a', 'bcd']))
	dump(cache.clear('dump'))
	assert cache.clear('a') == 1
	for i in 0 .. cache.clear('ab') {
		println(i)
	}
	go fn () {
		println(cache.clear('go'))
	}()
	$if windows {
		println(cache.clear('win'))
	}
}
