module main

import lib

const size = 4

struct Settings {
	name string = match size {
		4 { 'four' }
		else { 'other' }
	}
}

fn main() {
	settings := lib.make[Settings]()
	println(settings.name)
	println(lib.size)
}
