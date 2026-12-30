module main

import lib

struct Settings {
	name string
	double fn (int) int = fn (n int) int {
		return n * 2
	}
}

fn main() {
	settings := lib.named[Settings]('a')
	println(settings.name)
	println(settings.double(4))
}
