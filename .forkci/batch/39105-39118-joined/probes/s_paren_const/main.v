module main

import m


fn main() {
	println((m.size))
	println((m.conf).n)
	println(((m).conf).n)
	println((m.items)[1])
	println((m.items).len)
	println((m.conf).total())
	println(((m).conf).total())
}
