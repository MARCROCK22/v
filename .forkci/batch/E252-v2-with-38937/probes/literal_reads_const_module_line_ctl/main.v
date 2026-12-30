module main

import lib

const size = 4

struct Settings {
	add fn (int) int = fn (n int) int {
		return n + size
	}
}

fn main() {
	settings := lib.make[Settings]()
	println(settings.add(4))
	println(lib.size)
}
