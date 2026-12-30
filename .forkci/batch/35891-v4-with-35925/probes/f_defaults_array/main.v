module main

import lib
import m

fn main() {
	println(m.n())
	println(lib.cloned)
	println(lib.upper)
	c := lib.Config{}
	println(c.n)
	println(c.s)
	println(lib.text().trim_space())
}
