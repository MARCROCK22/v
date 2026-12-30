module main

import lib { Rev }

struct Thing {
	n int
}

fn main() {
	o := lib.Outer[string]{}
	println(o.names(1))
	println(o.names[int](1))
	println(o.name())
	t := lib.Outer[Thing]{}
	println(t.names(1))
	println(t.names[Thing](Thing{}))
	r := Rev[int, Thing]{}
	println(r.names(true))
	println(r.names[bool](true))
	i := lib.Items[string]{}
	println(i.names(true))
	println(i.names[bool](true))
	println(lib.from_lib())
}
