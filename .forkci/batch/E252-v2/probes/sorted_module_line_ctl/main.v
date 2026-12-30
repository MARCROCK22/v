module main

import lib

struct Settings {
	names []string = ['b', 'a'].sorted()
}

fn main() {
	settings := lib.make[Settings]()
	println(settings.names)
}
