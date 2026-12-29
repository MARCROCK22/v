module main

import m
import items
import conf

fn main() {
	_ = items.hello()
	_ = conf.hello()
	println(m.Box{}.v.n)
}
