module main

import boxes

fn make[T](x T) string {
	b := boxes.Box{
		v: x
	}
	return b.name()
}

fn main() {
	println(make(2))
	println(make('a'))
}
