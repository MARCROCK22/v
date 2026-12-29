module main

import m


fn main() {
	println((m).counter)
	(m).counter = 5
	(m).counter++
	println((m).counter)
	println((m).get())
}
