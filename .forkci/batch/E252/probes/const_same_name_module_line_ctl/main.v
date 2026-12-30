module main

import lib

const size = 4

struct Settings {
	limit int = size
}

fn main() {
	settings := lib.make[Settings]()
	println(settings.limit)
	println(lib.size)
}
