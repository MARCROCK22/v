module main

import lib

enum Kind {
	a
	b
}

struct Settings {
	kind Kind = Kind.b
	same Kind = .b
}

fn main() {
	settings := lib.make[Settings]()
	println(int(settings.kind))
	println(int(settings.same))
	println(int(lib.Kind.b))
}
