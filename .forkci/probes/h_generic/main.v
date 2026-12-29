module main

import m
import items
import conf

fn mk[T]() T {
	return T{}
}

fn main() {
	_ = items.hello()
	_ = conf.hello()
	println(mk[m.Box]().v)
	println([]m.Box{len: 2}[1].v)
	println((&m.Box{}).v)
}
