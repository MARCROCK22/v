module main

import lib

struct Settings {
	double fn (int) int = fn (n int) int {
		return n * 2
	}
}

fn main() {
	list := lib.list[Settings](2)
	settings := list[1]
	println(settings.double(4))
}
