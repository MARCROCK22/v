module main

import boxes { Box }

fn make[T](x T) string {
	return Box{
		v: x
	}.with(x).name()
}

fn main() {
	println(make(2))
	println(make('a'))
}
