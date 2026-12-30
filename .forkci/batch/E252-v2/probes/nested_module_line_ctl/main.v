module main

import lib

struct Settings {
	double fn (int) int = fn (n int) int {
		return n * 2
	}
}

struct Outer {
	settings Settings
}

fn main() {
	outer := lib.make[Outer]()
	println(outer.settings.double(4))
}
