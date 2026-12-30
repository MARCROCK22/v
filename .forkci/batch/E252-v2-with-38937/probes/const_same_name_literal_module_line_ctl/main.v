module main

import lib

const size = 4

struct Settings {
	limit int = size
	double fn (int) int = fn (n int) int {
		return n * 2
	}
}

fn main() {
	settings := lib.make[Settings]()
	println(settings.limit)
	println(settings.double(4))
	println(lib.size)
}
