module main

import boxes as bx

fn make[T](x T) string {
	return bx.Box{
		v: x
	}.with(x).name()
}

fn main() {
	println(make(2))
	println(make('a'))
}
