module main

import m


fn main() {
	println((m).twice(4))
	f := (m).twice
	println(f(3))
	println((m).id[int](5))
	println((m).id('x'))
	t := spawn (m).twice(6)
	println(t.wait())
	println((m).maybe(0) or { 8 })
	if v := (m).maybe(3) { println(v) }
	println([1, 2].map((m).twice(it)))
	defer { println((m).twice(50)) }
}
