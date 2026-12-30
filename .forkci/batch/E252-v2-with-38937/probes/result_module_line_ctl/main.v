module main

import lib

struct Settings {
	double fn (int) int = fn (n int) int {
		return n * 2
	}
}

fn main() {
	settings := lib.try_make[Settings]()!
	println(settings.double(4))
}
