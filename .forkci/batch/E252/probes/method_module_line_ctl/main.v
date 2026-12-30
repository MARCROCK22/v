module main

import lib

struct Settings {
	double fn (int) int = fn (n int) int {
		return n * 2
	}
}

fn main() {
	maker := lib.Maker[Settings]{}
	settings := maker.make()
	println(settings.double(4))
}
