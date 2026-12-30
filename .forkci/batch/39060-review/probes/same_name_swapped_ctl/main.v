module main

import lib

fn make() lib.Pair[string, int] {
	return lib.Pair[string, int]{
		a: 'x'
		b: 1
	}
}

struct Shop {
	pair lib.Pair[string, int]
}

fn main() {
	p := make()
	println(p.names[bool]())
	println(make().names[bool]())
	println(Shop{make()}.pair.names[bool]())
}
