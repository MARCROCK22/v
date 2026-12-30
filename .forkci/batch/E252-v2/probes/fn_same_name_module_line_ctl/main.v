module main

import lib

fn step(n int) int {
	return n + 1
}

struct Settings {
	next int = step(6)
}

fn main() {
	settings := lib.make[Settings]()
	println(settings.next)
	println(lib.step(6))
}
