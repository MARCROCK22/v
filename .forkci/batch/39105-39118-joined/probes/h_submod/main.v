module main

import m
import m.conf

fn main() {
	println(m.direct())
	println(m.Box{}.v)
	println(m.Box{}.w)
	println(conf.n)
}
