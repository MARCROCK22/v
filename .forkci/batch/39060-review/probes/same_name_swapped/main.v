module main

import lib

type Pair[A, B] = lib.Pair[B, A]

fn make() Pair[int, string] {
	return Pair[int, string]{
		a: 'x'
		b: 1
	}
}

struct Shop {
	pair Pair[int, string]
}

fn main() {
	p := make()
	println(p.names[bool]())
	println(make().names[bool]())
	println(Shop{make()}.pair.names[bool]())
}
