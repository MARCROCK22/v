module main

import lib

type Id = int
type Ids = []Id
type Code = int
type Codes = []Code

fn main() {
	c := lib.Holder[Codes]{
		value: [Code(1)]
	}
	println(lib.lists(c.all()))
	println(lib.lists_inside(c))
	println(lib.names_inside(c))
	println(lib.first(c.all()))
	i := lib.Holder[Ids]{
		value: [Id(2)]
	}
	println(lib.lists(i.all()))
	println(lib.lists_inside(i))
	println(lib.names_inside(i))
	println(lib.first(i.all()))
	l := lib.Holder[lib.Ids]{
		value: [lib.Id('x')]
	}
	println(lib.lists(l.all()))
	println(lib.lists_inside(l))
	println(lib.names_inside(l))
	println(lib.first(l.all()))
}
