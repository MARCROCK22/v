module main

import lib

fn step(n int) int {
	return n + 1
}

struct Settings {
	next fn (int) int = step
}

fn main() {
	settings := lib.make[Settings]()
	println(settings.next(6))
	println(lib.step(6))
}
