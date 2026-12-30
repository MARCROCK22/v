module main

import m
import items
import text
import conf
import table
import fixed
import limit

__global gg m.Box
__global hh = m.Box{}

fn main() {
	_ = items.hello()
	_ = text.hello()
	_ = conf.hello()
	_ = table.hello()
	_ = fixed.hello()
	_ = limit.hello()
	println(gg.n)
	println(hh.n)
}
