module main

import m
import x as conf

fn main() {
	_ = conf.hello()
	println(m.Box{}.v)
}
