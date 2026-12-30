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
	println(m.Out{}.n)
	println(m.Out{z: 1}.n)
	println(m.Out{k: 1}.n)
}
