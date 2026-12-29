module main

import m
import a
import b

fn main() {
	_ = a.hello()
	_ = b.hello()
	println(m.Box{}.v)
}
