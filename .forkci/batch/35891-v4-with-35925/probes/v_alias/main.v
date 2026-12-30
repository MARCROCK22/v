module main

import items as lst
import m

fn main() {
	println(m.n())
	println(lst.clone())
	println(lst.first())
	println(lst.to_upper())
	println([1, 2].map(it.str()))
}
