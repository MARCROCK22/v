module main

import lib

struct Settings {
	double fn (int) int = |n| n * 2
}

fn main() {
	settings := lib.make[Settings]()
	println(settings.double(4))
}
