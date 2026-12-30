module main

import lib

struct Outer[T] {
	lib.ItemHolder
	extra T
}

struct Plain {
	lib.ItemHolder
}

fn main() {
	o := Outer[string]{}
	println(o.name())
	println(o.names35(1))
	println(o.names35[bool](true))
	p := Plain{}
	println(p.name())
	println(p.names35(1))
	println(p.names35[bool](true))
	println(lib.inside())
}
