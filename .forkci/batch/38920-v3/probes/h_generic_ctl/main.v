module main

import m

fn mk[T]() T {
	return T{}
}

fn main() {
	println(mk[m.Box]().v)
	println([]m.Box{len: 2}[1].v)
	println((&m.Box{}).v)
}
