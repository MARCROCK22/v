module main

import m
import items
import text
import conf
import table
import fixed
import limit

fn mk[T]() T {
	return T{}
}

fn main() {
	_ = items.hello()
	_ = text.hello()
	_ = conf.hello()
	_ = table.hello()
	_ = fixed.hello()
	_ = limit.hello()
	println(mk[m.Box]().n)
	o := opt() or { m.Box{k: 3} }
	println(o.n)
}

fn opt() ?m.Box {
	return none
}
