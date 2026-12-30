module main

import boxes

fn make[T](x T) string {
	return boxes.Box{
		v: x
	}.name()
}

fn main() {
	println(make(2))
	println(make('a'))
}
