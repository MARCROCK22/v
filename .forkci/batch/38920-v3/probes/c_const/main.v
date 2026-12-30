module main

import m
import items
import text
import conf
import table
import fixed
import limit

const cc = m.Box{}

struct Mine {
	m.Box
	q m.Box
}

fn main() {
	_ = items.hello()
	_ = text.hello()
	_ = conf.hello()
	_ = table.hello()
	_ = fixed.hello()
	_ = limit.hello()
	println(cc.n)
	println(Mine{}.n)
	println(Mine{}.q.n)
}
