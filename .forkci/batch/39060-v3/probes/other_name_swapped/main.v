module main

import lib

type Turned[A, B] = lib.Pair[B, A]

fn make() Turned[int, string] {
	return Turned[int, string]{
		a: 'x'
		b: 1
	}
}

struct Shop {
	pair Turned[int, string]
}

fn main() {
	p := make()
	println(p.names[bool]())
	println(make().names[bool]())
	println(Shop{make()}.pair.names[bool]())
}
