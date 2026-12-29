module main

import m
import items
import text
import conf
import table
import fixed
import limit

fn main() {
	_ = items.hello()
	_ = text.hello()
	_ = conf.hello()
	_ = table.hello()
	_ = fixed.hello()
	_ = limit.hello()
	println(m.c1)
	println(m.c2)
	println(m.c3)
	println(m.c4)
}
