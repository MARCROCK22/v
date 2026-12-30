module main

import m
import conf

fn main() {
	b := m.Box[string]{}
	println(b.v)
	println(b.w)
	println(conf.n)
}
